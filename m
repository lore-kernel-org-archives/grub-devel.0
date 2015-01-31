Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YHWKz-0003D9-IX
	for mharc-grub-devel@gnu.org; Sat, 31 Jan 2015 06:35:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35701)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YHWKx-0003CN-2Z
	for grub-devel@gnu.org; Sat, 31 Jan 2015 06:35:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YHWKw-0005CX-AO
	for grub-devel@gnu.org; Sat, 31 Jan 2015 06:35:39 -0500
Received: from mail-we0-x231.google.com ([2a00:1450:400c:c03::231]:37130)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YHWKv-0005C5-RG
	for grub-devel@gnu.org; Sat, 31 Jan 2015 06:35:38 -0500
Received: by mail-we0-f177.google.com with SMTP id l61so31268802wev.8
	for <grub-devel@gnu.org>; Sat, 31 Jan 2015 03:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=criVlpCODbfCI7CWhdl341FFy1PZ47yKGvhYTwD86P0=;
	b=04ggYcZpNKWMmkESAqWewJz3WbaGT6k0qXNVqx7tmQMBfFmWSUPD57s9YSymRG+SU/
	dLjfBtYZrodjT3JvdpV0OFlNiFeakei5ZFLpWNxHPPw+SuywN3+R6XJG7tMZnhxAcm1/
	AeFNFx3JoNmKV7ydmoewn8+BFdhEM6EwZQ3PuXtd6P6m0cZDjqRFDRdLR6Z/1uRgw1go
	9ohWRtKKYla6SP4fgf9j87Utmd1qqXQ6Qw/oerweORa29yjEOZU0Z+GdGPACx8mDCQmo
	d/Dsv1MWH9leorUpnersY2CTn735twejXCaslR0J4Of83+BCfXR0m0WvVF9AaeNCcvHE
	ov2w==
MIME-Version: 1.0
X-Received: by 10.195.17.137 with SMTP id ge9mr17077475wjd.44.1422704136200;
	Sat, 31 Jan 2015 03:35:36 -0800 (PST)
Received: by 10.194.205.200 with HTTP; Sat, 31 Jan 2015 03:35:34 -0800 (PST)
Date: Sat, 31 Jan 2015 12:35:34 +0100
Message-ID: <CAN9vWDJOzr6WVQi82kSpO1at38NETPUf4CdWMRE8_sMqaEOezg@mail.gmail.com>
Subject: R_ARM(_THM)_MOVT_ABS(_NC) support
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::231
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
X-List-Received-Date: Sat, 31 Jan 2015 11:35:40 -0000

Hi,

when compiling grub with O2 or O3 on a ARM target mkimage fails with
"error: relocation4 X is not implemented yet" for
R_ARM_THM_MOVT_ABS and R_ARM_THM_MOVW_ABS_NC (thumb)
or R_ARM_MOVW_ABS and R_ARM_MOVW_ABS_NC (arm)

Michael

