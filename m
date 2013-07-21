Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V0tfW-0008Ql-3b
	for mharc-grub-devel@gnu.org; Sun, 21 Jul 2013 09:27:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56219)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1V0tfT-0008Po-LV
	for grub-devel@gnu.org; Sun, 21 Jul 2013 09:27:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1V0tfS-0000FZ-LB
	for grub-devel@gnu.org; Sun, 21 Jul 2013 09:27:19 -0400
Received: from mail-we0-x232.google.com ([2a00:1450:400c:c03::232]:46882)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1V0tfS-0000FG-EF
	for grub-devel@gnu.org; Sun, 21 Jul 2013 09:27:18 -0400
Received: by mail-we0-f178.google.com with SMTP id u57so665965wes.23
	for <grub-devel@gnu.org>; Sun, 21 Jul 2013 06:27:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	bh=j6S6cHYXbd88loA5MqLIZTjd2U1rmtA7CyMYADD8lU4=;
	b=L+xiMiSMfzd5huxn8gnwUuzqtCCwHl9oIT8Ixd6iP5AORosnFwsoVb3NiHkKn3eQDZ
	8Kpt1BkhRDXOCzJJIGNBitQkNr+hpTP3XezysdHUMP6B13g/BzN8aF2n7H1em59UAoJW
	1cJ/KmTrFz6H4jk0Z+adyEmxfNGkQkFqxCIW6SyD/oiZ6ngs1CqaIACTJEo5Iv60Mfp7
	T5BWpJXLf4011jjX1N43U+MythWRFvlV/WzAqPMcy55hvS32aryvt59QxSIEfvz2qqK5
	JE8KdLTBdWqYm/J1/z0inkH2XKLwcG63sshljOO3bXMcYtFbMn6r/mV6U95/5icgGFqn
	WS3Q==
X-Received: by 10.194.243.164 with SMTP id wz4mr16842542wjc.28.1374413236987; 
	Sun, 21 Jul 2013 06:27:16 -0700 (PDT)
Received: from [192.168.1.37] (c2433-1-88-160-112-182.fbx.proxad.net.
	[88.160.112.182])
	by mx.google.com with ESMTPSA id h8sm34476159wie.1.2013.07.21.06.27.16
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 21 Jul 2013 06:27:16 -0700 (PDT)
Message-ID: <51EBE1B3.3060508@gmail.com>
Date: Sun, 21 Jul 2013 15:27:15 +0200
From: =?ISO-8859-1?Q?Gr=E9goire_Sutre?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Build failure: GRUB_DISK_DEVICE_UBOOTDISK_ID
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::232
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
X-List-Received-Date: Sun, 21 Jul 2013 13:27:20 -0000

Latest trunk fails to build with:

commands/nativedisk.c: In function 'get_uuid':
commands/nativedisk.c:63:3: error: enumeration value 
'GRUB_DISK_DEVICE_UBOOTDISK_ID' not handled in switch [-Werror=switch]
cc1: all warnings being treated as errors

This is on Debian GNU/Linux with gcc 4.7.3.

Grégoire

