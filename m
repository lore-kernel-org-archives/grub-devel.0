Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VFOxG-0000nU-Oy
	for mharc-grub-devel@gnu.org; Fri, 30 Aug 2013 09:41:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53546)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VFJ3c-0004OW-Ae
	for grub-devel@gnu.org; Fri, 30 Aug 2013 03:23:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VFJ3W-0005ma-Gm
	for grub-devel@gnu.org; Fri, 30 Aug 2013 03:23:48 -0400
Received: from mail-ve0-x235.google.com ([2607:f8b0:400c:c01::235]:38011)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VFJ3W-0005mP-AK
	for grub-devel@gnu.org; Fri, 30 Aug 2013 03:23:42 -0400
Received: by mail-ve0-f181.google.com with SMTP id jz10so1084140veb.40
	for <grub-devel@gnu.org>; Fri, 30 Aug 2013 00:23:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=GDK6yZOCHHtSyT3S5w/TepPa+PTBUYj5XETitL2su8Y=;
	b=AEbEYEJOYHVUt+vZnAOI45w4SMhwnL6+a5lCMHx//fkuxXEBLnk+Ihzd/FaXhpfJQB
	aYdptMoMKt1Oaax6vYpvqpWW2BfZX4VDfD38M1Tx2YmWvoKb8TQ2PDiMveAeMpwW90U3
	GN8lSLEbnA/PDoXcxnFiyxATU+t0fPgCaQaiM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to
	:content-type;
	bh=GDK6yZOCHHtSyT3S5w/TepPa+PTBUYj5XETitL2su8Y=;
	b=Y2owlvxyrernNytDSmjuEi9GQ+xXfOMCWxLt4uZ+Tq6yl8QXpYC/Xm/Mt3gJFBomI/
	G956VRo3pldqgv4wZCZVR/AVqJze4FWr0bdYkC5TwkXAPWrCUCvsflQutxx0JvnTf3sa
	21yQYkm6HL8rQCT0zXPE3V7wZeTC2Hr6NvKF26wS0SCdEqmteJ8TZMcKu/h2AyUZFunO
	pyaKNoyjJlUHD7SxYE0GiwbYhXu8pJhoiD/wjSZWDOPfDBBb97GKIEAzpR7vPGbDDBe4
	qZII8GEoqDbSclZj/TNxBi0w7o0MgMYoqM/+WmixR5SDdL3lg0I7tinC0n5jPQ1PYT8A
	hj+g==
X-Gm-Message-State: ALoCoQnoCduXcki7amaO+U79NQjHEjcV6area+uIRD6t2xXe9A6HPyV23lA6KiB4y9QAMkzpYEl4
MIME-Version: 1.0
X-Received: by 10.52.99.66 with SMTP id eo2mr5344009vdb.18.1377847421528; Fri,
	30 Aug 2013 00:23:41 -0700 (PDT)
Received: by 10.220.76.68 with HTTP; Fri, 30 Aug 2013 00:23:41 -0700 (PDT)
X-Originating-IP: [83.66.201.163]
Date: Fri, 30 Aug 2013 10:23:41 +0300
Message-ID: <CAPSTskuR14ZOh45rVpyD4Xg2RtUD3F_J-w8R5hu0xcBfWmSAaQ@mail.gmail.com>
Subject: grub2 boot root-on-zfs errors
From: "Raif S. Berent" <rsb@berentweb.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=20cf307f37c21d7f3b04e5251a78
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::235
X-Mailman-Approved-At: Fri, 30 Aug 2013 09:41:37 -0400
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
X-List-Received-Date: Fri, 30 Aug 2013 07:23:54 -0000

--20cf307f37c21d7f3b04e5251a78
Content-Type: text/plain; charset=ISO-8859-1

My system is FreeBSD_9.2-stable_amd64_HDD-layout=GPT
grub version=grub2-2.00_1, and grub is on its own partition (/boot/grub)
zpool version: 5000, with root on the zpool
FreeBSD's bootloader is able to boot this pool, while various grub2
attempts have failed. I think the reason is that grub2 has problems with
recognizing FreeBSD's zpools. As an example of why I think this:

# grub-probe /dev/ada0p2 (partition where zpool resides)
grub-probe: error: cannot find a device for /dev/ada0p2 (is /dev mounted?).

# ls /dev/ada0*
/dev/ada0   /dev/ada0p1  /dev/ada0p2  /dev/ada0p3

Regards.

--20cf307f37c21d7f3b04e5251a78
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div>My system is FreeBSD_9.2-stable_amd64_HDD-layout=
=3DGPT<br></div>grub version=3Dgrub2-2.00_1, and grub is on its own partiti=
on (/boot/grub)<br></div>zpool version: 5000, with root on the zpool<br><di=
v></div>
<div>FreeBSD&#39;s bootloader is able to boot this pool, while various grub=
2 attempts have failed. I think the reason is that grub2 has problems with =
recognizing FreeBSD&#39;s zpools. As an example of why I think this:<br>
<br># grub-probe /dev/ada0p2 (partition where zpool resides)<br>grub-probe:=
 error: cannot find a device for /dev/ada0p2 (is /dev mounted?).<br><br># l=
s /dev/ada0*<br>/dev/ada0=A0=A0 /dev/ada0p1=A0 /dev/ada0p2=A0 /dev/ada0p3<b=
r><br>
</div><div>Regards.<br></div></div>

--20cf307f37c21d7f3b04e5251a78--

