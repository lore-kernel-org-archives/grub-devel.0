Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BTYNk-0004Vv-Gb
	for mharc-grub-devel@gnu.org; Thu, 27 May 2004 23:50:08 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BTXdn-0003YQ-Bj
	for grub-devel@gnu.org; Thu, 27 May 2004 23:02:39 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BTWQa-00063J-HI
	for grub-devel@gnu.org; Thu, 27 May 2004 21:45:27 -0400
Received: from [212.250.162.6] (helo=dircache01-winn.maildmz.private.ntl.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BTVtN-0007os-MD
	for grub-devel@gnu.org; Thu, 27 May 2004 21:10:47 -0400
Received: from bfg.reinhouse.freeserve.co.uk ([217.137.173.8])
	by dircache01-winn.maildmz.private.ntl.com with SMTP id
	<20040528011033.PJN9657.dircache01-winn.maildmz.private.ntl.com@bfg.reinhouse.freeserve.co.uk>
	for <grub-devel@gnu.org>; Fri, 28 May 2004 02:10:33 +0100
Received: from tim by bfg.reinhouse.freeserve.co.uk with local (Exim 4.32)
	id 1BTUQH-0002tz-9n
	for grub-devel@gnu.org; Fri, 28 May 2004 00:36:29 +0100
From: Timothy Baldwin <T.E.Baldwin99@members.leeds.ac.uk>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 27 May 2004 23:22:28 +0100
User-Agent: KMail/1.6.2
References: <200405221621.51788.T.E.Baldwin99@members.leeds.ac.uk>
	<200405231903.10997.okuji@enbug.org>
In-Reply-To: <200405231903.10997.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
	micalg=pgp-sha1; boundary="Boundary-03=_xomtAe4Jh2rF2BH";
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Message-Id: <200405272322.41029.T.E.Baldwin99@members.leeds.ac.uk>
Sender: Timothy Baldwin <tim@reinhouse.freeserve.co.uk>
Subject: Re: RISC OS/ARM port
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 28 May 2004 03:50:06 -0000


--Boundary-03=_xomtAe4Jh2rF2BH
Content-Type: multipart/mixed;
  boundary="Boundary-01=_komtAy6JSk3X8V6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

--Boundary-01=_komtAy6JSk3X8V6
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Sunday 23 May 2004 18:03, Yoshinori K. Okuji wrote:
> On Saturday 22 May 2004 17:21, Timothy Baldwin wrote:

> > Currently in the design of GRUB 2 there is an incorrect asumption
> > that filing systems are either based on disks or networks. I propose
> > to rectify this whilst keeping code size down by:
> >
> > Creating a struct grub_fs_device_driver, which contains a pointer to
> > either struct grub_disk_dev or struct grub_net_dev, and maintain a
> > single linked list of disk drivers, net drivers, and standalone
> > filing systems.
> >
> > Convert struct grub_device from pointers to a unoin to simplify the
> > code by removing memory allocations.
>
> Could you elaborate on your idea more? What is "standalone filing
> systems"? How do they work?

By "standalone filing systems" I was refering to filing systems which do no=
t=20
use the Grub disk or network interfaces, the example which concerns me at=20
present is an interface to the filing system API of a (ROM-resident) host=20
operating system.=20

Currently Grub supports it own filing systems on disks supported by externa=
l=20
drivers, with paths such as:
(fd0)/boot/grub/normal.mod
(ADFS::0)/normal.mod

The structure is there to support network filing system, again with paths=20
identifying network devices, with filing systems determined by the network=
=20
device. It may make more sense to have the filing system in the path.

I intend to add to the RISC OS port I am working on support for the native=
=20
RISC OS filing system API, with paths such as:

(native)ADFS::0/$/boot/grub/normal.mod
(native_untranslated)ADFS::0.$.boot.grub.normal/mod
(native)<foobar$Dir>/boot/grub/normal.mod
(native_untranslated)<foobar$Dir>.boot.grub.normal/mod

I propose that instead of having seperate lists of network device drivers a=
nd=20
disk drivers, we would have a unified list.=20

The name and next members are removed from struct grub_disk_dev and struct=
=20
grub_net_dev. A linked list is keep of a new sructure:

struct grub_dev_driver
{
  const char *name;

  /* Open the device named NAME, and set up DEV.  */
  grub_err_t (*open) (const char *name, struct grub_dev *dev);

  struct grub_dev_driver *next;
  union
  {
    struct grub_disk_dev disk;
    struct grub_net_dev net;
    void *data;
  };
};

Disk drivers would have a modified grub_disk_open as their open function. T=
he=20
list list walking code in grub_disk_open would be moved to grub_device_open=
,=20
and the register/dergister functions moved from disk.c to device.c.

struct grub_device
{
  /* The binding filesystem.  */
  struct grub_fs *fs;

  struct grub_disk *disk;
  struct grub_net *net;
};

The member "fs" is moved from "struct grub_net" to "struct grub_device", to=
=20
allow for filing systems which don't use grub's disk or network support.

My RISC OS port now has support for discs, modules and both rescue mode and=
=20
normal mode command prompts work, except some console problems.

To deal with variable console sizes I propose creating a new member in "str=
uct=20
grub_term", and removing asumptions:

grub_uint16_t (*getsize) (void);

The width of the terminal croodinates should be increased as they are in=20
danger of overflowing, I suggest to 16 bits.


And finally a fix for a couple of (almost) null pointer derefrences, patch=
=20
attached.

	* kern/dl.c (grub_dl_load_file): Check for null pointer returned
	from grub_dl_load_core.
	* genmk.rb (PModule): Allocate storage to common symbols
	when linking modules.


=2D-=20
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalit=
ion
No to software patents!    No to DRM/EUCD - hands off our computers!

--Boundary-01=_komtAy6JSk3X8V6
Content-Type: text/x-diff;
  charset="iso-8859-1";
  name="patch2.diff"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline;
	filename="patch2.diff"

=2D-- grub2.orig/kern/dl.c	2004-04-04 14:46:01.000000000 +0100
+++ grub2/kern/dl.c	2004-05-26 21:09:44.000000000 +0100
@@ -548,6 +548,8 @@
     goto failed;
=20
   mod =3D grub_dl_load_core (core, size);
+  if (! mod) goto failed;
+ =20
   mod->ref_count =3D 0;
=20
  failed:
=2D-- grub2.orig/genmk.rb	2004-04-04 14:45:59.000000000 +0100
+++ grub2/genmk.rb	2004-05-27 00:37:19.000000000 +0100
@@ -117,7 +117,7 @@
=20
 #{@name}: #{pre_obj} #{mod_obj}
 	-rm -f $@
=2D	$(LD) -r -o $@ $^
+	$(LD) -r -d -o $@ $^
 	$(STRIP) --strip-unneeded -K grub_mod_init -K grub_mod_fini -R .note -R .=
comment $@
=20
 #{pre_obj}: #{objs_str}

--Boundary-01=_komtAy6JSk3X8V6--

--Boundary-03=_xomtAe4Jh2rF2BH
Content-Type: application/pgp-signature
Content-Description: signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQBAtmowjXSPyZ9/z+QRAmssAJ9bTfTFjvr+O7UogmDiLwzuOoEpygCghQkr
Bei5u4bQpmGWhXtOpRhFEes=
=zeyU
-----END PGP SIGNATURE-----

--Boundary-03=_xomtAe4Jh2rF2BH--


