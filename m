Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1Tto-00028K-28
	for mharc-grub-devel@gnu.org; Sat, 25 Feb 2012 21:31:44 -0500
Received: from eggs.gnu.org ([208.118.235.92]:41818)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S1Ttd-00026S-LS
	for grub-devel@gnu.org; Sat, 25 Feb 2012 21:31:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S1TtR-0003px-PK
	for grub-devel@gnu.org; Sat, 25 Feb 2012 21:31:33 -0500
Received: from nm18-vm0.bullet.mail.sp2.yahoo.com ([98.139.91.214]:46652)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S1TtR-0003pj-Fx
	for grub-devel@gnu.org; Sat, 25 Feb 2012 21:31:21 -0500
Received: from [98.139.91.65] by nm18.bullet.mail.sp2.yahoo.com with NNFMP;
	26 Feb 2012 02:31:20 -0000
Received: from [98.139.91.37] by tm5.bullet.mail.sp2.yahoo.com with NNFMP;
	26 Feb 2012 02:31:20 -0000
Received: from [127.0.0.1] by omp1037.mail.sp2.yahoo.com with NNFMP;
	26 Feb 2012 02:31:20 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 132282.41675.bm@omp1037.mail.sp2.yahoo.com
Received: (qmail 55227 invoked by uid 60001); 26 Feb 2012 02:31:19 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1330223479; bh=zYnPCivINEC7pKPc3Gr0vPYv55ZWCEpeGk74tDY/KxM=;
	h=X-YMail-OSG:Received:X-Mailer:Message-ID:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=HiIwdJ857CcSWjQQotg3C1LplOX8Vx1/XMJbdJkuzi3HNtsq7bher8DDtGXZCnplEvtMl6CEBKSgTQZZbQJ+4jkJPZTmT3X9s4/WDX3JW7txt3ZeRlB7UUieghohPMxJO//yn1l2CksuldCbQjz3V5mGjR34oNLJV5RV/qJL5Qs=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:Message-ID:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=osdDLWPspl76WNc6tnsVUPdinHSx4+6na3BdSYAvYMSFyZq2S/8Kg+MrwQ5pGK9UeWPRW8j1lHAnr6hxGRpcmnKl2ThpK4vW9+SVSwA/ZT7Sb/h0ObkQPZlXSLJ1Tv1LxC4H/TQhFLeOkgLkjVO9qRl0Ie4gVAAvOlWqdlSxkOI=;
X-YMail-OSG: PXpP1g0VM1mgHUp_j4SPs3fVgzpEaHYH60kliJ9Zd1X5MJL
	Fe17FHc0xH7BtfVDwuNDU65lbw16HIODCTSw_XQNPZTEYP2dzDjfMcRxHKEq
	tPSy3D5VQx_YFuHQggWp.7r8UxuQkv5cwioogDbxurpL2EB2jQMzi.YhPW8Y
	Fwv4Y05lHrEGp6qHogx.9oPB0cGyr3pPQzbbd8A7vC9oBlgL_snPoY1ek6mM
	cmuA7u1r6c.c_zfczS4K94JLy1lnnh_5lm.YS6jrT1L6yWozbV1C9xZtcW_n
	ZM9.eqErK5DbfGITNa2MGLmyZQrXn4AXrvUqC5FBB9SaVOhsXy8Jol0F2Wr0
	.OOlEJl.aCltXL1mL0NzDKvnixUfzwVrPkhmZ3AqRCKaqZkh.qxofBSbw2DQ
	XblRLgKc5Ro.mBI6vhXW4so0rzfPqoZxrDpM6flxY.xyzIocVIH5Zai00BO0 OcZgF
Received: from [190.213.201.176] by web113517.mail.gq1.yahoo.com via HTTP;
	Sat, 25 Feb 2012 18:31:19 PST
X-Mailer: YahooMailWebService/0.8.116.338427
Message-ID: <1330223479.53564.YahooMailNeo@web113517.mail.gq1.yahoo.com>
Date: Sat, 25 Feb 2012 18:31:19 -0800 (PST)
From: Towheed Mohammed <towheedm@yahoo.com>
Subject: GFXMENU: Allow for the use of a background image in the terminal
	window
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.139.91.214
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
X-List-Received-Date: Sun, 26 Feb 2012 02:31:41 -0000

Because GRUB_THEME takes precedence over GRUB_BACKGROUND, the terminal-wind=
ow never shows a background image.=A0 Could we allow for the use of a backg=
round image in the terminal-window?=A0 This will certainly make a theme mor=
e complete.=0A=0AI can think of two ways to do this:=0A1.=A0 Remove the pre=
cedence of GRUB_THEME over GRUB_BACKGROUND in 00_header and patch the code =
to scale the image properly to flt within the center slice of the terminal =
window.=0A2.=A0 Allow the center slice to be used as a background image.=A0=
 Presently, the image for the center slice is replaced by a black backgroun=
d.=0A=0AThank you.=0ATowheed Mohammed=0A

