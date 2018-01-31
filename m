Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1egsM3-0006rf-Hf
	for mharc-grub-devel@gnu.org; Wed, 31 Jan 2018 08:23:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57018)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel@bouissou.net>) id 1egsM1-0006qK-Ep
	for grub-devel@gnu.org; Wed, 31 Jan 2018 08:23:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel@bouissou.net>) id 1egsLw-0004aU-M3
	for grub-devel@gnu.org; Wed, 31 Jan 2018 08:23:09 -0500
Received: from relay4-d.mail.gandi.net ([2001:4b98:c:538::196]:41720)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <michel@bouissou.net>) id 1egsLw-0004Zp-FC
	for grub-devel@gnu.org; Wed, 31 Jan 2018 08:23:04 -0500
X-Originating-IP: 90.85.188.1
Received: from [10.0.2.15] (unknown [90.85.188.1])
	(Authenticated sender: michel@bouissou.net)
	by relay4-d.mail.gandi.net (Postfix) with ESMTPSA id C983E1720B2;
	Wed, 31 Jan 2018 14:23:02 +0100 (CET)
Subject: Re: A thread on grub-bug could need attention
To: Thomas Schmitt <scdbackup@gmx.net>, grub-devel@gnu.org
References: <0036d2c3-10a3-578e-ec23-cb9d0cd5796d@bouissou.net>
	<12169785686438886321@scdbackup.webframe.org>
From: Michel Bouissou <michel@bouissou.net>
Message-ID: <0d4af3a4-98aa-12c5-72aa-c5cb976dce21@bouissou.net>
Date: Wed, 31 Jan 2018 14:22:57 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.2
MIME-Version: 1.0
In-Reply-To: <12169785686438886321@scdbackup.webframe.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Language: fr-FR
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2001:4b98:c:538::196
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 31 Jan 2018 13:23:10 -0000

Hi,

Le 31/01/2018 à 13:20, Thomas Schmitt a écrit :
> This run too ?
>
>   grub-mkrescue -o output.iso minimal \
>                 --xorriso=...path.../grub-mkrescue-sed.sh \
>                 -partition_offset 16  
>
I would assume that I need to create a "minimal" directory with a
"dummy" file inside like previously ?

However, I don't have any "grub-mkrescue-sed.sh" file on the system on
which I would try to build the USB key...

[root@tiru ~]# pacman -Ql grub | grep rescue
grub /usr/bin/grub-mkrescue
grub /usr/share/man/man1/grub-mkrescue.1.gz

Kind regards.

ॐ

-- 
Michel Bouissou <michel@bouissou.net> OpenPGP ID 0xEB04D09C


