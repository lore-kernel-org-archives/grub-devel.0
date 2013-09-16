Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VLwu7-0008OK-3t
	for mharc-grub-devel@gnu.org; Tue, 17 Sep 2013 11:09:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34257)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mail@jan-reiss.de>) id 1VLg95-0002Im-8G
	for grub-devel@gnu.org; Mon, 16 Sep 2013 17:15:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mail@jan-reiss.de>) id 1VLg8x-0001bp-2C
	for grub-devel@gnu.org; Mon, 16 Sep 2013 17:15:47 -0400
Received: from mx01.busymouse.de ([83.246.107.204]:54352)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mail@jan-reiss.de>) id 1VLg8w-0001ba-Qs
	for grub-devel@gnu.org; Mon, 16 Sep 2013 17:15:38 -0400
Received: from [83.246.107.112] (helo=SRV112.busymouse.de)
	by mx01.busymouse.de stage1 with esmtpsa (Exim MailCleaner) 
	id 1VLg8u-0007qk-Do for <grub-devel@gnu.org> 
	from <mail@jan-reiss.de>; Mon, 16 Sep 2013 23:15:36 +0200
Received: from [10.8.0.6] (85.214.235.23) by owa.busymouse.de (83.246.107.112)
	with Microsoft SMTP Server (TLS) id 14.2.247.3;
	Mon, 16 Sep 2013 23:16:11 +0200
X-MailCleaner-SPF: none
Message-ID: <523774F1.2050203@jan-reiss.de>
Date: Mon, 16 Sep 2013 23:15:29 +0200
From: Jan Reiss <mail@jan-reiss.de>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130804 Thunderbird/17.0.8
MIME-Version: 1.0
To: <grub-devel@gnu.org>
Subject: grub as option rom
X-Enigmail-Version: 1.5.2
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
X-Originating-IP: [85.214.235.23]
X-EXCLAIMER-MD-CONFIG: f48db94a-1a25-4260-9150-52be1c9e1871
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 83.246.107.204
X-Mailman-Approved-At: Tue, 17 Sep 2013 11:09:25 -0400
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
X-List-Received-Date: Mon, 16 Sep 2013 21:15:55 -0000


-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Hi there,

as more and more mainboards become dual bios compatible and are
flashable online via flashrom.
i thought it might be a good idea if grub could be compiled as option
rom to be included into the standard bios firmware.
Does anyone have an idea how to achive this, i found plop as a
bootmanager which is capable to be installed as option rom,  so i
thought maybe grub is able to do this too?

Best Regards from GER,
JR
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (GNU/Linux)

iQIcBAEBAgAGBQJSN3TxAAoJELCQ8YnvhKnRd6YQAJycD2w6m38FgcT3XuMamVxp
3ByqbkZoyN9+Hyt5aSTwwPPk+kVt2hytCTvoSWXwpCEbuTeoHKEoTroZB/9+TJRC
DFT3OwUYBHh62c1CQ5n1V3DIbJl2fp0J58ycmhYjoJUZtTR/V5sNUFNe/W7zlRER
RQNIb1KvHPovaaXT3j6eK+CwsqLtHljXXE10Jm3J01TSDspAkOxItiMo58wrAIq1
eKoQ1Sp3wInEN6c2MpghKflrD072QdRXnS66EUrG92XDUDGD0lk506gu82QtJ6Lm
6PckrShJ/PVf1o1f3p8IPDcThDVQtYegPK7mHKtriW+7qIXsWqka+Bx24mqeTMLY
z1McUk+QxAUgJPmQFz0d9GqVpPg7Q0y9I0J3J9yWF9YcGjbxe26ALfh/p22mGGn5
Jivzjp1IbqriXAq5JQf8WZSAQpJt160TpElUOCkovD5njsE0FeViv7BA+0gV6Gst
axRTmFNbWEu9NmMaaK16oXBuohzZrxe4ydnLKn08uVpVeHfe94l5ElHz9dihcMJX
Fcok3ItCPBfPi0UZqX7Pvc8QMACEkQnUqP51sH8FoN/KrM59v9xdZ4zkBuEvx+Kw
zo/zip79Xqk+YWZqZ/Q1YzTojJFa2mwtplzFPomw3BJ/XxGbUAKnFCWULwO90vk5
ycw8qfIU4qO66B+zxeLX
=SizY
-----END PGP SIGNATURE-----


