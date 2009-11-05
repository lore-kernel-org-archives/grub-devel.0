Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N66cd-0001Dm-Db
	for mharc-grub-devel@gnu.org; Thu, 05 Nov 2009 12:59:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N66cZ-00018V-MH
	for grub-devel@gnu.org; Thu, 05 Nov 2009 12:59:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N66cU-0000zd-Az
	for grub-devel@gnu.org; Thu, 05 Nov 2009 12:59:42 -0500
Received: from [199.232.76.173] (port=58955 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N66cT-0000xy-JT
	for grub-devel@gnu.org; Thu, 05 Nov 2009 12:59:37 -0500
Received: from mail-ew0-f228.google.com ([209.85.219.228]:63380)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mardok45@gmail.com>) id 1N66cR-0006fp-Vl
	for grub-devel@gnu.org; Thu, 05 Nov 2009 12:59:36 -0500
Received: by ewy28 with SMTP id 28so265288ewy.42
	for <grub-devel@gnu.org>; Thu, 05 Nov 2009 09:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=qJ8isXS/8KOuaU7e/Sd/o9Tjui0ActXaeJ/Yl41H5/I=;
	b=CMCcgVB5saGl3eW4paGv/atcH42O+S9rODnECz5tabiFtKrTKozx+zVmzrf/rC/q7U
	wu01sGQOyuouovX+eCDfxX5aXCysH5iLWDS9CCgdTJPMfZrxLq6hrW+PaaM5E2qxglLY
	3Et5uTzouBy3qi7cUnwxylZixDNT8AknlR47c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=tzzKT4yXKrGbji4UA233k+UzAuZT4Zp8+2gEASYTzrNalyNvqKMLiI+SlRKUIOtK+1
	P4IYkEJWW6qrJSlTMBBy05zmo4vSBxup/uwFxiiZxEdoisWUuZZiqaodRsmyVCaTW+ID
	U4WM7bL48UNnUBCsoyMu4eKgi5vprMUrMxk48=
MIME-Version: 1.0
Received: by 10.213.23.199 with SMTP id s7mr3714585ebb.80.1257443970840; Thu, 
	05 Nov 2009 09:59:30 -0800 (PST)
Date: Thu, 5 Nov 2009 12:59:30 -0500
Message-ID: <8bb81f540911050959u4a240e62wc005f99ea2ee28de@mail.gmail.com>
From: mardok45 <mardok45@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=000e0cdf986234fa7d0477a37d8e
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Feature request: network devices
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
X-List-Received-Date: Thu, 05 Nov 2009 17:59:44 -0000

--000e0cdf986234fa7d0477a37d8e
Content-Type: text/plain; charset=ISO-8859-1

I'm attempting to load Grub2 off a DHCP server with Macintosh's (PowerPC)
Netboot.

I am able to boot Grub2, but it gives me the following errors:

error: no such disk
Unsupported type network for device last-boot
Unsupported type network for device last-boot
error: no such disk

I'd like to make a feature request to have network device drivers.  It'd be
nice to be able to boot off the network and be prompted with a menu that
allows you to boot into one of several different Linux environment contained
on a server.  Maintenance and imaging are the main things I want to use this
for.

--000e0cdf986234fa7d0477a37d8e
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

I&#39;m attempting to load Grub2 off a DHCP server with Macintosh&#39;s (Po=
werPC) Netboot.<br><br>I am able to boot Grub2, but it gives me the followi=
ng errors:<br><br>error: no such disk<br>Unsupported type network for devic=
e last-boot<br>
Unsupported type network for device last-boot<br>error: no such disk<br><br=
>I&#39;d like to make a feature request to have network device drivers.=A0 =
It&#39;d be nice to be able to boot off the network and be prompted with a =
menu that allows you to boot into one of several different Linux environmen=
t contained on a server.=A0 Maintenance and imaging are the main things I w=
ant to use this for.<br>

--000e0cdf986234fa7d0477a37d8e--


