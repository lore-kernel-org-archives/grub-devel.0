Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VdwAH-00041a-IO
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2013 01:00:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35913)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ascanio.alba7@gmail.com>) id 1VdwAE-00040y-Ap
	for grub-devel@gnu.org; Wed, 06 Nov 2013 01:00:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ascanio.alba7@gmail.com>) id 1VdwAD-0006IS-5n
	for grub-devel@gnu.org; Wed, 06 Nov 2013 01:00:26 -0500
Received: from mail-vc0-x241.google.com ([2607:f8b0:400c:c03::241]:40179)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ascanio.alba7@gmail.com>) id 1VdwAD-0006IL-0E
	for grub-devel@gnu.org; Wed, 06 Nov 2013 01:00:25 -0500
Received: by mail-vc0-f193.google.com with SMTP id lh4so1286609vcb.4
	for <grub-devel@gnu.org>; Tue, 05 Nov 2013 22:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=e4Xt4hX067tEE97Aa6oBxaQYRaHOX6ZWs7AbhUMIepE=;
	b=C93bJrPD7dICOjWXkiW+XUTy2XJ28rR8E8d6b8FOU8bs8BwREmvj8vsiJpWj2Ly2FR
	DyubExRjkOCPtMzwv+fdd5CfdXO9tv4EMUGXLbEkqIf6B3atKLJjLbWrXMnaL+hrTDcz
	YwURC1ZXaTLzXQ51TyV/0koilWLPszX9T9nolaPgpHClk9/R/tE1DN36oQZ9+G2MY5Yh
	miqJdHc2JIBOScxLdxu4s45ecnQRxfyAJq7PzrRN9dCO6m6e3KbjhWpKSqWBDwyZI3nX
	4nK0ATa4BalUFgs2jlVnZNQHYvP6MpQmSTNkZJFzkECnGwPwwHtGvxEHafSzCJ62xz/P
	AL/g==
MIME-Version: 1.0
X-Received: by 10.52.164.16 with SMTP id ym16mr674454vdb.39.1383717624263;
	Tue, 05 Nov 2013 22:00:24 -0800 (PST)
Received: by 10.58.191.1 with HTTP; Tue, 5 Nov 2013 22:00:24 -0800 (PST)
Date: Wed, 6 Nov 2013 14:00:24 +0800
Message-ID: <CADkWibd9Ow+oL3SxDUBeTjWkj4m3j6K_1EvhvYNV=svZOk2PNg@mail.gmail.com>
Subject: UEFI/PXE: couldn't send network packet
From: Anthony Alba <ascanio.alba7@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11c22e5876b8f704ea7bdd3b
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::241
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
X-List-Received-Date: Wed, 06 Nov 2013 06:00:27 -0000

--001a11c22e5876b8f704ea7bdd3b
Content-Type: text/plain; charset=ISO-8859-1

Hi,

I have hit a Dell UEFI BIOS (PowerEdge R720 with
Broadcom LAN-on-motherboard 2 x 10GbE 2 x 1GbE) which
loads GRUB by PXE but GRUB itself hits "error: couldn't send network
packet" and cannot download grub.cfg.

GRUB shows 8(!) efinet cards; there are four physical NICs,
each with 2 mac addresses (one for LAN, one for iSCSI offload).
This is  a Broadcom BCM57800.

However efinet0 efinet1 are given the same mac address
similarly for efinet2, efinet3 etc etc instead, the mac addresses should
differ by 1.

The box boots fine with grub-legacy, and an older BIOS/NIC firmware (in
fact that is how I got it to install). After the BIOS/NIC firmware upgrade
the problems started.

net_ls_addrs, net_ls_cards net_ls_routes don't look suspicious (except for
the duplicate mac addresses).

Anthony

--001a11c22e5876b8f704ea7bdd3b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<div><br></div><div>I have hit a Dell UEFI BIOS (PowerE=
dge R720 with=A0</div><div>Broadcom LAN-on-motherboard 2 x 10GbE 2 x 1GbE) =
which</div><div>loads GRUB by PXE but GRUB itself hits &quot;error: couldn&=
#39;t send network packet&quot; and cannot download grub.cfg.<br>
</div><div><br></div><div>GRUB shows 8(!) efinet cards; there are four phys=
ical NICs,</div><div>each with 2 mac addresses (one for LAN, one for iSCSI =
offload).</div><div>This is =A0a Broadcom BCM57800.</div><div><br></div><di=
v>
However efinet0 efinet1 are given the same mac address=A0</div><div>similar=
ly for efinet2, efinet3 etc etc instead, the mac addresses should differ by=
 1.</div><div><br></div><div>The box boots fine with grub-legacy, and an ol=
der BIOS/NIC firmware (in fact that is how I got it to install). After the =
BIOS/NIC firmware upgrade the problems started.</div>
<div><br></div><div>net_ls_addrs, net_ls_cards net_ls_routes don&#39;t look=
 suspicious (except for the duplicate mac addresses).</div><div><br></div><=
div>Anthony</div><div><br></div><div><br></div></div>

--001a11c22e5876b8f704ea7bdd3b--

