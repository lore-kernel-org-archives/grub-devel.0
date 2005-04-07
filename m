Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJeSk-0004aF-40
	for mharc-grub-devel@gnu.org; Thu, 07 Apr 2005 17:22:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DJeSc-0004Xo-2P
	for grub-devel@gnu.org; Thu, 07 Apr 2005 17:22:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJeSS-0004Sr-30
	for grub-devel@gnu.org; Thu, 07 Apr 2005 17:22:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJeSR-0004NW-Pf
	for grub-devel@gnu.org; Thu, 07 Apr 2005 17:22:35 -0400
Received: from [213.146.113.242] (helo=scice.schottelius.org)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DJenw-0000Hu-EE
	for grub-devel@gnu.org; Thu, 07 Apr 2005 17:44:48 -0400
Received: (qmail 5597 invoked by uid 1000); 7 Apr 2005 21:46:10 -0000
Date: Thu, 7 Apr 2005 23:46:10 +0200
From: Nico -telmich- Schottelius <nico-linux-grub@schottelius.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050407214610.GF5211@schottelius.org>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="wLAMOaPNJ0fu1fTG"
Content-Disposition: inline
User-Agent: echo $message | gpg -e $sender  -s | netcat mailhost 25
X-Linux-Info: http://linux.schottelius.org/
X-Operating-System: Linux 2.6.11.6
Subject: [BUG+Experiences] grub2 on ppc
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Apr 2005 21:22:49 -0000


--wLAMOaPNJ0fu1fTG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello dear developers!

First impressions: It is somehow next to work.

1. The problem is that my / (root) is xfs, which is not support yet.

Marco, can you fix that? ;-)

2. The second thing which is a bit ugly is that grub2 lists
(hd) (hd,...) _AND_ (ultra0) (ultra0,...)

which describes the same harddisk. This is a bit confusing for me.

3. grub once killed itself/hangup: I typed
   linux (hd,3)/usr<TAB> (hda4 =3D=3D my /)
   But I cannot reproduce it!

4. When typing
   linux (hd3)/<tab> grub does NOT say "no such device" or something
   similar, but prints a new line. For someone who does not see the
   typo, he'll be the one who asks on support channels.

   Btw, the same behaviour is seen when doing
   linux (hd,3)<tab> (on the not readable xfs partition). I really
   would like to see "Cannot read that filesystem (yet)."-message.


5. When loading grub after the _first_ yaboot prompt
   (where one can select openfirmware, macos, linux) grub
   does not cleanly overwrite the text written before!

That's it for the first time.

Please tell me when those things are fixed and I'll try again.

Nico

--=20
Keep it simple & stupid, use what's available.
Please use pgp encryption: 8D0E 27A4 is my id.
http://nico.schotteli.us | http://linux.schottelius.org

--wLAMOaPNJ0fu1fTG
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.0 (GNU/Linux)

iQIVAwUBQlWqILOTBMvCUbrlAQKJRg//e2r6cs7tFr6DTnExajYAWhRpieMKHe8z
vXiDIB0lrTqOTy3a3r5a/mLPaCTylZ1SdNw9UOpVg4mHMIfLe7iY3v3qRhN5rzkP
71yL15MIOlLPTanfRuFvsah1Y1vJBTtka1dxXg4RmMqSVz2ye7d6bwdi7L0orpKH
uL0J2y98jswS7ByosbUmMzFR4T/+hxa/QuulQwtxUFITChcUrUULNOzvBXYQ67l3
kfFpdvK0pXkvAsatsZ/KcZw1cUZCI5/anCAajYw0Dj3eY94TEj9tZHESl4FXdfmx
in92UOfnmDbYtvDQXLVajmYPrGQfpzSeHp0wm2poa2L54SzNKHAU0VlD39x+WtQC
w5l0H6a0DVEdH9P4+ok/UV4OQuQfYR7pmEu4vClu/Wfew54vlA2ZF6omzHkeV0mO
C5l+eI7r4xQqVUZfq63MF/XNFuYuYmG1ZWZ62kchjicSmC5/NcigHnMkehJrM1r/
/CJlu/ccYHU9tvHWCmlSoZ3lhOSp9l868vr6GN681mMrN7Z8cIVBq+fykpkWREYI
To+U/ysfFOTJ2tztQfl1clfvy38qhKQ1Rt2WaSEp/CW02FzJpTg7xLlR27/7m9L8
enbKb8PRnRBa+MRy6f8fuWeDUa+8p+R3BLVlRa9/Er6b63Xokii+5sWknxZxOhNF
mEhXxeIOHCE=
=J9No
-----END PGP SIGNATURE-----

--wLAMOaPNJ0fu1fTG--


