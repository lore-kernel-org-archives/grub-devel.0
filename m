Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RJUk4-0003uh-0c
	for mharc-grub-devel@gnu.org; Thu, 27 Oct 2011 14:31:52 -0400
Received: from eggs.gnu.org ([140.186.70.92]:51274)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <slevy@tieronedesign.com>) id 1RJUk1-0003uS-3F
	for grub-devel@gnu.org; Thu, 27 Oct 2011 14:31:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <slevy@tieronedesign.com>) id 1RJUjz-0003Di-PK
	for grub-devel@gnu.org; Thu, 27 Oct 2011 14:31:49 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:36559)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <slevy@tieronedesign.com>) id 1RJUjz-0003DY-FH
	for grub-devel@gnu.org; Thu, 27 Oct 2011 14:31:47 -0400
Received: by wyg34 with SMTP id 34so3830310wyg.0
	for <grub-devel@gnu.org>; Thu, 27 Oct 2011 11:31:46 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.207.205 with SMTP id fz13mr18223443wbb.0.1319740306281;
	Thu, 27 Oct 2011 11:31:46 -0700 (PDT)
Received: by 10.180.86.129 with HTTP; Thu, 27 Oct 2011 11:31:46 -0700 (PDT)
Date: Thu, 27 Oct 2011 14:31:46 -0400
Message-ID: <CAHOq+Oox3WkmTQDPBG3PQY4YVW4i0JEhhnfC4gx-pv5_10aJEQ@mail.gmail.com>
Subject: [PATCH] Export functions to allow any module to perform primitive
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
X-List-Received-Date: Thu, 27 Oct 2011 18:31:50 -0000

Hello all,

These two commits make it straightforward for any module to interact
with serial devices. The essential change is making grub_serial_find
non-static and declaring it in serial.h, but I also added some inline
convenience functions so you can call grub_serial_port_whatever(port,
other-args) instead of port -> driver -> whatever(port, other-args).

Cheers,
Shea Levy

# Bazaar merge directive format 2 (Bazaar 0.90)
# revision_id: slevy@tieronedesign.com-20111027174603-nnuo06kfc3cwwqin
# target_branch: http://bzr.savannah.gnu.org/r/grub/trunk/grub/
# testament_sha1: 8aca8d33bc1fbdcfd66d4082429c751629561875
# timestamp: 2011-10-27 14:11:36 -0400
# base_revision_id: phcoder@gmail.com-20111027010427-w9m1evhnf25d47bp
#
# Begin patch
=3D=3D=3D modified file 'grub-core/term/serial.c'
--- grub-core/term/serial.c	2011-10-14 17:16:37 +0000
+++ grub-core/term/serial.c	2011-10-27 17:14:47 +0000
@@ -125,7 +125,7 @@

 =0C

-static struct grub_serial_port *
+struct grub_serial_port *
 grub_serial_find (char *name)
 {
   struct grub_serial_port *port;

=3D=3D=3D modified file 'include/grub/serial.h'
--- include/grub/serial.h	2011-02-19 12:18:05 +0000
+++ include/grub/serial.h	2011-10-27 17:46:03 +0000
@@ -96,6 +96,29 @@

 void EXPORT_FUNC(grub_serial_unregister) (struct grub_serial_port *port);

+  /* Convenience functions to perform primitive operations on a port.  */
+static inline grub_err_t grub_serial_port_configure
+	(struct grub_serial_port *port,	struct grub_serial_config *config)
+{
+	return port->driver->configure (port, config);
+}
+
+static inline int grub_serial_port_fetch (struct grub_serial_port *port)
+{
+	return port->driver->fetch (port);
+}
+
+static inline void grub_serial_port_put (struct grub_serial_port *port,
+								const int c)
+{
+	port->driver->put (port, c);
+}
+
+static inline void grub_serial_port_fini (struct grub_serial_port *port)
+{
+	port->driver->fini (port);
+}
+
   /* Set default settings.  */
 static inline grub_err_t
 grub_serial_config_defaults (struct grub_serial_port *port)
@@ -117,6 +140,7 @@

 void grub_ns8250_init (void);
 char *grub_serial_ns8250_add_port (grub_port_t port);
+struct grub_serial_port *grub_serial_find (char *name);
 extern struct grub_serial_driver grub_ns8250_driver;
 void EXPORT_FUNC(grub_serial_unregister_driver) (struct
grub_serial_driver *driver);


# Begin bundle
IyBCYXphYXIgcmV2aXNpb24gYnVuZGxlIHY0CiMKQlpoOTFBWSZTWazKkq4AA6NfgAQwUHf//3o=
E
GAC////6YAdPvWgB0VR0OgMgAAwlISGg0A09NIaAAAAZABKQKR7FN6TSh6gDCaA0AaBpoxzAATA=
A
EwAAAAAEiU1I2oyNNNM0ENPSNlA0YQZMgcwAEwABMAAAAABJEEaExMgAmQ01TbVDyKeoG1DyigW=
I
+afofqUzXRSBesLqdnN7ncZGSFdGPyqnIPwST8mmkF2kh5dNEyWcLIVSLY9ILQXBqDpH5+Z/f78=
O
UIQMuuKGE1KnXQmDbY3jnS4pHKmK/fgdiUTGJzQ6/J3Ov9h7S31NU9S/zQdQaakwmYZfiJpCEZZ=
L
ZUMIXkxEtUrzF+Cgg9RnsElu1CcRtdFiLJAuNTxBnKGOr4FKTgG46IPDfxTjTN41ZQjJ6vb/XZQ=
A
iHYmf7OewGSR6EwZebgyltDWRPoCghqxxV1kV7zlDf6IKAhgO2AajgSvGuiO7nlY1QjwMDJk/kO=
5
ogEUceicKkySPMpMxMhxI6iYKe8u4mCKOmggiss0JTRce8CeZjViUIYcai0/CJIhmkaGp3IhfWk=
h
1B0bw0+RCTIRYhwFREExImQCBLU6mW678DYccSxGo0n91T6ILoH2KwXMyLiGQwLewh88tXnEgcS=
u
AXheZMbeqqsY/M60aQA2j4NOx98UGkmT5g8uYVTUK0IeMSJNFCG/N0G7PVSJcCrIzLSAMEkXCnX=
A
OMDltiF9tAuehQYRSx8MVitlMYJInUkpxtEMC5WQMwYSsK8BNiWAmLlIpvRUVlP4HMENCmWZaVl=
x
lVqxCq+4wKhwyncF99MQwMJ1jJXiiTX/qzaXESGeSXPF4FRdYCtxMZkyx6yuesrz0BKI6pMTBYr=
U
tL+CIjEIQMbKAjGo5gVOGAqCPBVgwpQCCLBxZjlKNlspopuWZmlswWyg3RGMJSoo4ZicrGt3oDr=
H
Ea4X2bAmToPuHkUJbq51Rron0NrKY0RBE6kTtUSvUUWkrKGsthgOhi2UCy/8rufMapjk3xIFhqH=
L
CZMdjSOiI6UkOTGkioVYFcxiiPoi89jJWrYOzDGsZmPI8l1ozDVKKwRTaOS2DQ2N7polCZzYm8k=
Q
DUlgO4EEh/rxmgICumUJJaRlwc4Hn6WEN36s8MQ9ZGBeB3Bbke4ku7aw1EzrqywBURNEzvYjsYm=
m
3t3yvDbA7S5TKEzf6+s6XiCZSEC/kpnjzSN6Hq6DnOFlHE5q06C5sm05VucTT08rjgc5mfzBxg5=
C
2gI0374l9vDNKrAFJLIioR1UUtiOvQjcEWxChYbxgVgqJMOB1LTWx5F5ol+FA6mRx+yMARZ3Rfv=
D
hifqvueF1vKH2THvpJqrC89vuQy6EibcpHwDnv45/ysFVz8DA5isANZ1bldPXt6Dgh9f7kZa69b=
D
DHqYFhFpnbe5bPqQD89TyNCGEyWMIB5b9w6MCLHdJKJMEekRyYIpxC8c1pkH5OQIsAmemkq37Nq=
q
R+xtNAb28yLFdP2PkWU4VIkcuW3iYnluFkj/q814VYUb0nyJLse4K4E5BWzYoEcEQCKixrGvZml=
p
E58o4y8tQmMdQh6QrRm/if681lvGMCosrCkk0ORWWigFkAgkelQkdkeILMEMe1EOgrBVBabTcMm=
J
B3AsRHG6RNLh6mwmYILkVa0HgIXo38qlhDituaOALgLeBtRYhgOAFqC0cCCAigiCH4IbI9CiKzQ=
V
gsFekhvonPlEEWBsJo1DTMJEkRUSY6cqBDuZMjrwVChMwTApshhIb2TocKyY6HF9QURQIpDMlmK=
B
ATguG9UFkjDRwL4pCgUQcJgj4JIihv00ZjFgELUvCHokKIr5vsqSYr2DJknR8RTZs5WTGJozv5S=
5
i/reeYwxE/A0kad0C0bIP5n0R90RR6injxGA+rIlmBrIGgh1hUCniYHYtRNAGGk7otIjIuOMARO=
a
5hNEWSEw3qgUwHF6IfgfWZd2+PhkwwxoQGkizMnUwR0QOrA0smqK0xUhhxn9ytaGMwukBqeB5BH=
Z
sGFtp2IMLGGqIG4GCA2mocIJvMU0sBzMzz0i6G9D2m9kfIIuMwyiMbqlgBiKjOBW6UjEaXUP3mg=
W
bAYHZAUFZiZms16IaKgIIvBYDCRyCIL0FkKf9TAfwaTqhgcEfAZgr9tQVmAD+LuSKcKEhWZUlXA=
=3D

