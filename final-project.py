import requests
import os
from dotenv import load_dotenv
from sqlalchemy import create_engine, MetaData, String, Integer, DateTime, Numeric, Date, ForeignKey, Time
from sqlalchemy_utils import database_exists, create_database
from sqlalchemy.orm import DeclarativeBase, relationship, mapped_column, Mapped, Session, sessionmaker
from datetime import datetime, timezone, time
from typing import Optional
from alpha_vantage.timeseries import TimeSeries
from alpha_vantage.fundamentaldata import FundamentalData
import polars as pl
import pandas as pd

playerDataImport = pd.read_csv("NFL-data/yearly_player_stats_offense.csv")
teamDataImport = pd.read_csv("NFL-data/team_stats_2003_2023.csv")

username = os.getenv('PG_USERNAME')
password = os.getenv('PG_PASSWORD')
host     = os.getenv('PG_HOSTNAME')
port     = os.getenv('PG_PORTNUM')
database = 'nfl'

load_dotenv(override=True)

connection_url = f"postgresql://{username}:{password}@{host}:{port}/{database}"

engine = create_engine(connection_url)

if not database_exists(engine.url):
    create_database(engine.url)

metadata = MetaData()

metadata.reflect(bind=engine)

metadata.drop_all(engine, checkfirst=True)

class playerData(Base):
    __tablename__ = 'players'
    
    player_id: Mapped[int] = mapped_column(primary_key=True, nullable = False)
    primary_position: Mapped[str] = mapped_column(String(20), nullable = False)
    secondary_position: Mapped[str] = mapped_column(String(20), nullable = True)
    first_name: Mapped[str] = mapped_column(String(100), nullable = False)
    last_name: Mapped[str] = mapped_column(String(100), nullable = False)
    birthyear: Mapped[int] = mapped_column(Integer, nullable = True)
    draftyear: Mapped[int] = mapped_column(Integer, nullable = True)
    draftround: Mapped[int] = mapped_column(Integer, nullable = True)
    draftpick: Mapped[int] = mapped_column(Integer, nullable = True)
    college: Mapped[str] = mapped_column(String(100), nullable = True)


    #relationship
   
    player_season: Mapped[list["playerSeasonData"]] = relationship(back_populates="show")

class teamData(Base):
    __tablename__ = 'teams'
    
    team_id: Mapped[int] = mapped_column(primary_key=True, nullable = False)
    division: Mapped[str] = mapped_column(String(20), nullable = False)
    conference: Mapped[str] = mapped_column(String(20), nullable = False)
    city: Mapped[str] = mapped_column(String(50), nullable = False)
    team_name: Mapped[str] = mapped_column(String(50), nullable = False)
    founding: Mapped[datetime] = mapped_column(Date, nullable=False)

    #FK and relationship
    player_season_id: Mapped[int] = mapped_column(ForeignKey("player_seasons.player_season_id"), nullable=False)
    
    team_season: Mapped["teamSeasonData"] = relationship(back_populates="teams")

class playerSeasonData(Base):
    __tablename__ = 'player_seasons'
    
    player_season_id: Mapped[int] = mapped_column(primary_key=True, nullable = False)
    season: Mapped[int] = mapped_column(Integer, nullable = False)
    team: Mapped[str] = mapped_column(String(50), nullable = False)
    age
    years_exp
    games_played_season
    passing_yards
    pass_touchdown
    pass_attempts
    complete_pass
    incomplete_pass
    passing_air_yards
    receiving_air_yards
    interception
    receiving_yards
    receiving_touchdown
    targets
    receptions
    yards_after_catch
    rushing_yards
    rush_touchdown
    rush_attempts
    tackled_for_loss
    total_tds
    total_yards
    fumble
    fumble_lost
    fantasy_points_ppr
    fantasy_points_standard

    first_name: Mapped[str] = mapped_column(String(100), nullable = False)
    last_name: Mapped[str] = mapped_column(String(100), nullable = False)

    # FK and relationship
    season_id: Mapped[int] = mapped_column(ForeignKey("seasons.season_id"), nullable=False)
    season: Mapped["seasonData"] = relationship(back_populates="episodes")

class castData(Base):
    __tablename__ = 'cast_members'
    
    # Used 'person_id' as PK since a 'cast' refers to multiple people
    person_id: Mapped[int] = mapped_column(primary_key=True, nullable = False)
    url: Mapped[str] = mapped_column(String(1000))
    name: Mapped[str] = mapped_column(String(250), index = True, nullable = False)
    # Some cast members do not have the below data available (deathday should be nullable regardless)
    birthday: Mapped[str] = mapped_column(String(40), nullable=True)
    deathday: Mapped[str] = mapped_column(String(40), nullable=True)
    gender:  Mapped[str] = mapped_column(String(10), nullable=True)
    is_self: Mapped[bool] = mapped_column(nullable=True)
    voice: Mapped[bool] = mapped_column(nullable=True)

    # FK and relationship
    show_id: Mapped[int] = mapped_column(ForeignKey("tvshows.show_id"), nullable=False)
    show: Mapped["showData"] = relationship(back_populates="cast")
   
Base.metadata.create_all(engine)

Session = sessionmaker(bind=engine)