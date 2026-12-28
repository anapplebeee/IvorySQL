--
-- ora_ascii.sql: test ASCII function
--
--
select ascii(321) from dual;

select ascii(213.3f) from dual;

select ascii(123.4d) from dual;

select ascii('abc') from dual;

select ascii('xyz') from dual;

select ascii(to_char('2026-01-01'::date,'DD-MON-YYYY HH24:MI:SS')) from dual;

select ascii(to_char('2026-01-11 01:02:03.00'::timestamp,'DD-MON-YYYY HH24:MI:SS.FF6')) from dual;

select ascii(to_char('2026-01-22 01:02:03.00 +01:00'::timestamptz,'DD-MON-YYYY HH24:MI:SS TZH:TZM')) from dual;

select ascii('') is null from dual;
-- Multi-byte characters: pack all bytes of the first character big-endian.
select ascii('A') from dual;
select ascii('é') from dual;
select ascii('中') from dual;
select ascii('😀') from dual;
select ascii('é'::sys.oravarcharchar) from dual;
select ascii(cast('中' as varchar2(10))) from dual;
select pg_typeof(ascii('abc')) from dual;
select chr(ascii('a') + 1) from dual;
select ascii(null) is null from dual;
select ascii('é'::text) from dual;
select pg_typeof(ascii('é')) from dual;
