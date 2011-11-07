Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RNWVM-0006nJ-Ft
	for mharc-grub-devel@gnu.org; Mon, 07 Nov 2011 16:13:20 -0500
Received: from eggs.gnu.org ([140.186.70.92]:43466)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <slevy@tieronedesign.com>) id 1RNWVJ-0006m6-5G
	for grub-devel@gnu.org; Mon, 07 Nov 2011 16:13:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <slevy@tieronedesign.com>) id 1RNWVH-0003Oa-Es
	for grub-devel@gnu.org; Mon, 07 Nov 2011 16:13:17 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:50267)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <slevy@tieronedesign.com>) id 1RNWVH-0003OO-7X
	for grub-devel@gnu.org; Mon, 07 Nov 2011 16:13:15 -0500
Received: by wyg24 with SMTP id 24so5974118wyg.0
	for <grub-devel@gnu.org>; Mon, 07 Nov 2011 13:13:13 -0800 (PST)
MIME-Version: 1.0
Received: by 10.180.90.148 with SMTP id bw20mr9921203wib.33.1320700393544;
	Mon, 07 Nov 2011 13:13:13 -0800 (PST)
Received: by 10.180.105.230 with HTTP; Mon, 7 Nov 2011 13:13:13 -0800 (PST)
In-Reply-To: <CAHOq+Oox3WkmTQDPBG3PQY4YVW4i0JEhhnfC4gx-pv5_10aJEQ@mail.gmail.com>
References: <CAHOq+Oox3WkmTQDPBG3PQY4YVW4i0JEhhnfC4gx-pv5_10aJEQ@mail.gmail.com>
Date: Mon, 7 Nov 2011 16:13:13 -0500
Message-ID: <CAHOq+OpQd8EHJ8kFZnFsm0oT57s8Y14nQw3hggF4MM2ukCZ9cg@mail.gmail.com>
Subject: Re: [PATCH] Export functions to allow any module to perform primitive
	operations on serial port devices
From: Shea Levy <slevy@tieronedesign.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Nov 2011 21:13:18 -0000

Hello,

On Thu, Oct 27, 2011 at 2:31 PM, Shea Levy <slevy@tieronedesign.com> wrote:
>
> Hello all,
>
> These two commits make it straightforward for any module to interact
> with serial devices. The essential change is making grub_serial_find
> non-static and declaring it in serial.h, but I also added some inline
> convenience functions so you can call grub_serial_port_whatever(port,
> other-args) instead of port -> driver -> whatever(port, other-args).
>
> Cheers,
> Shea Levy
>

I've updated the patch to include a ChangeLog and to fix problems with tabs=
.
Cheers,
Shea Levy


# Bazaar merge directive format 2 (Bazaar 0.90)
# revision_id: slevy@tieronedesign.com-20111107210252-hpgs4r476o72t0vj
# target_branch: http://bzr.savannah.gnu.org/r/grub/trunk/grub/
# testament_sha1: 4ed3bc7da4813bab2e805390b044ff612e9fc869
# timestamp: 2011-11-07 16:09:33 -0500
# base_revision_id: phcoder@gmail.com-20111027010427-w9m1evhnf25d47bp
#
# Begin patch
=3D=3D=3D modified file 'ChangeLog'
--- ChangeLog 2011-10-27 01:04:27 +0000
+++ ChangeLog 2011-11-07 21:02:52 +0000
@@ -1,3 +1,12 @@
+2011-11-07 =A0Shea Levy =A0<slevy@tieronedesign.com>
+
+ Allow all modules to perform serial IO
+
+ * grub-core/term-serial.c (grub_serial_find): Remove static qualifier
+ * include/grub/serial.h: Add grub_serial_find() prototype
+ Add inlined grub_serial_port_* functions corresponding to each of the
+ functions in struct grub_serial_driver
+
=A02011-10-26 =A0Vladimir Serbinenko =A0<phcoder@gmail.com>

=A0 Support NTFS reparse points.
=3D=3D=3D modified file 'grub-core/term/serial.c'
--- grub-core/term/serial.c 2011-10-14 17:16:37 +0000
+++ grub-core/term/serial.c 2011-10-27 17:14:47 +0000
@@ -125,7 +125,7 @@



-static struct grub_serial_port *
+struct grub_serial_port *
=A0grub_serial_find (char *name)
=A0{
=A0 =A0struct grub_serial_port *port;
=3D=3D=3D modified file 'include/grub/serial.h'
--- include/grub/serial.h 2011-02-19 12:18:05 +0000
+++ include/grub/serial.h 2011-11-07 20:55:49 +0000
@@ -96,6 +96,29 @@

=A0void EXPORT_FUNC(grub_serial_unregister) (struct grub_serial_port *port)=
;

+ =A0/* Convenience functions to perform primitive operations on a port. =
=A0*/
+static inline grub_err_t grub_serial_port_configure
+ (struct grub_serial_port *port, struct grub_serial_config *config)
+{
+ =A0return port->driver->configure (port, config);
+}
+
+static inline int grub_serial_port_fetch (struct grub_serial_port *port)
+{
+ =A0return port->driver->fetch (port);
+}
+
+static inline void grub_serial_port_put (struct grub_serial_port *port,
+ const int c)
+{
+ =A0port->driver->put (port, c);
+}
+
+static inline void grub_serial_port_fini (struct grub_serial_port *port)
+{
+ =A0port->driver->fini (port);
+}
+
=A0 =A0/* Set default settings. =A0*/
=A0static inline grub_err_t
=A0grub_serial_config_defaults (struct grub_serial_port *port)
@@ -117,6 +140,7 @@

=A0void grub_ns8250_init (void);
=A0char *grub_serial_ns8250_add_port (grub_port_t port);
+struct grub_serial_port *grub_serial_find (char *name);
=A0extern struct grub_serial_driver grub_ns8250_driver;
=A0void EXPORT_FUNC(grub_serial_unregister_driver) (struct
grub_serial_driver *driver);

# Begin bundle
IyBCYXphYXIgcmV2aXNpb24gYnVuZGxlIHY0CiMKQlpoOTFBWSZTWdwP64gABSXfgGAwUHf//3o=
k
ngC////6YAkLvq7Y+jzoADO7N3uMiuEJKolDKmI1GQaGgaeiAAAAGjQAJKATCDQmmkp7Kh6g0Gg=
B
kADQc0xMBGmBGEYAAAAmEYCSRqE2oj0mmTQaaPUZDIAND1GmmjQIpI0TU9Apt6lHlPKaaHtRMmJ=
5
GoNAACKQmhGmgJkaYmg1MpphPUZANGhpQJKQFEujSiRCGsMav0tGFjHZhEcCAmS1D2ttQBXMIDf=
i
zPg1VcK/8Dt71Sr8OeNDfGiBbj2RzhKKhVzovkOUnK4q4WwwBGttkoI0aC1ZZixxjE5yyG+wRyh=
S
t0iISIiGCPpehWjlCB3bpEFlJTN9kqE5UiyFK8syu82mwHJ9s/aukz4Za8lO0GqpTxTDSC0MJhi=
G
4o7QmUs0bg3lxQ7KBma6TE1/2czEoXLSzIFhQA8iITy2Ir7LiGYBMgD6bjXdw5lZw8p3JvIDi1p=
I
jEsIjvbxt46tyDlBfi80KOvUSzszoJgqMytH2SO7rCEA6FwQnlIIam8PgPe2PEGixe3l7MN/JC2=
+
nGnkplVYQ9mtOXY8jbqbs9hKUpSk5MCLwcxAQwkrnwnyNlAqur3aiJhkCDy90gAvMl0oruJKk5y=
S
+pTk41yDirJbsxYTW4uzCWr4W2lMUJue+Z6WWezuq5GcH1XchUOA0VmTrtFzQYWFSNrUNtC0YAJ=
h
Ss14Dp72aButlEAGCyJKwIGH4QE2C1uZ9RAULYtUlrnLjY7LbrcsluqbfoGXKRto9b0Bd10XbTa=
H
A6bgUGA/iZy+3pckQ2GQN3iuHKBjuZPJUyOBymsGKC8SNluLwFKdF1IysgC+6CkgYidxMflN3aC=
R
wSlIXjFgSxCeAOiAN2U4xIkksR0C/FHoUcIG7dBkDAF60GgqkszNOBgSSnndz6DTzu2ga98O7gy=
g
lupNLtCssClWjob7V0MexGkzSj0i/k1pYJuWYPahYGZMEwuKwUwQTbTzFmVUfsTVolXmpI36zeM=
y
5F0DUlHPbEuPtrIUA3vXAiGSB8p1QbA1iYR462rYtERYRWYwNj3dAoMfy3Yu3nOnV0TfR5AFcnE=
y
KTHHabJF5cGugS2scJnCzA0hvYoObfSGVNewDBUwWbMjYE1wPa1EUGBtaRRCiCmGMKuSUAYl9os=
p
RGkc8qCfhJo0yOE81WojWcwpmeiTwwLaMG1YxvR4Y5Dm2KwwK2iV6Xlf3B1z1UNkw4UIDcSrT5c=
0
tN5jGXEP0ZmRgWjojdJ8EokmKEsomhAwNSpsYEBspk6E8TH01JGyeJik5xqfiHtfxMpbVkylsbq=
G
LGLBN2tWUOlktGQlgyasWLaJcpdVhvTwXSF/m6wlG6URBKIIOsiIiDD1vvDnSphwHrVd2N7i/KM=
A
RBEH4vmR/HodDmubT6+k6oT0wvkq4MZIQExcYZYFCCREGXv76okwNdQwO6VReffxMfPgXVgwPt0=
M
p6xIg866XQp8AeY+qIe4jZuTa2u0POPfoQMgbIbRtO3GvShnTTvQkFINOUMZI65T13bPTtyClpv=
5
M7+vGKvHwE19Z6hLuJvcYRNKF9el1m6+MM47s3FhpTzy3hEKjluMaXxEEhZq6IeTai2WA2CCBWO=
P
jaRLI+JBrQvHe7zAiRNI5dTn7O03DcQcTnlew5yBzAYCQ5SanE6bZZshoJ5+76pzsPA6mtxm+Q9=
S
rPLiug37wjU/pedEPO7nLy+8J6jAtCD7tjULi9+tj810OxxyQUZt9+h+AQcY28WPV4t9QahaJ1Y=
w
YDVqbAxI6hn8Zk7xnOf0XOTyqNSSb9I6POVeWKEiTkcpkaWcb3pwpN4ao72Y5j1O85mlYQgTXOc=
Q
Gzt3sh0lIfMUKNVXxo8JtqrkOI7iRrCEf9C1VyKVfI8dZG3r3haubtoYkekjjoJbhw48yFizyj3=
S
wHDEmQPe4gVLeDhBoj+w+cPiC8ckeNd7YHR9AcwMmfzhwtN8iDyZkKSkf4Nar1FhvYDuh3kA3u4=
f
FcRqDgMMMdIv8JPeFo4H9Dk+vYFg7qHMp1NwbRQgYrdRa6weZSTWYFogdC+4qaKsHTcMgcQNo3m=
s
ax+Klw5rysmBswdLY5Ub1toj2JVkHVwtDG1KRvDbqXxQ3g9am2+ByjCHYDgjRkDNEoD5WKszeMG=
t
+djaXcFhzuQHUGhAIPQJB6jNcE62q7mKvbgVarZYWkiTcqw9UL43heXtrnSECpAwIHoEJJoEGJs=
J
D8AZgSKgCIEkSQoDt2pQdA5+XMb9JG0z2gJMxo+guVeDNK1jCK7CHIpUYifJZF4LRDTUkZzPcsm=
/
sYCBPtNer41iCJRIyFrD1jcO7T3FeY/TidCCCiUHXymZGCgb7KLxWtZmV2EIdY98hnoU0tRkKil=
W
JAqXmL7GS2IJjoPaORowuU7ZqtapxCq0hFhjAALEJIblr0ITGet4zch0HDhDBBDiiamkRBEEgqq=
8
kZBkTVDEEWlzBakEiJBBIiXvC5M8OwMCxT8pEzkFN24geu/ozgdE9lAOwICbHwHVczSgR4AWoaC=
y
bsaUOUDndayLXZA+CrjaDoayDXamZTOhcRJDFISbnImbQ8CwANEIZnAGqAOTOaDadVUIQwpgYqT=
H
FAxHOSUCzilQYQs8ZqS4Idocr6lgZKvQFAcp5sSXPOB/xdyRThQkNwP64gA=3D

