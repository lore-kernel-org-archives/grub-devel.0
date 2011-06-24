Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qa2lf-0007t6-4Y
	for mharc-grub-devel@gnu.org; Fri, 24 Jun 2011 05:33:39 -0400
Received: from eggs.gnu.org ([140.186.70.92]:47540)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zepini@gmail.com>) id 1Qa2lc-0007sE-HY
	for grub-devel@gnu.org; Fri, 24 Jun 2011 05:33:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zepini@gmail.com>) id 1Qa2lb-0003TN-B2
	for grub-devel@gnu.org; Fri, 24 Jun 2011 05:33:36 -0400
Received: from mail-vx0-f169.google.com ([209.85.220.169]:38215)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zepini@gmail.com>) id 1Qa2lb-0003TJ-1q
	for grub-devel@gnu.org; Fri, 24 Jun 2011 05:33:35 -0400
Received: by vxg38 with SMTP id 38so2440027vxg.0
	for <grub-devel@gnu.org>; Fri, 24 Jun 2011 02:33:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=TujdDn10lkoaFYr8KPm+299mMd7fduK0ixJ7Eh0/REk=;
	b=BD8/BB3Hdf0bP4/4qmciU7Q0cWYAPgAZSoQteaT3vsYyOZ2lIOTiqwZKIOsqvX55sO
	ckbMh4AX5Zl1gZKS8xcmawoi5HROuWv373JaL2qN/PGczVBTyphRPK2mZYcpfBPnGU3J
	LMl6zSw2KNvRsq2Q3Z79qYTIiNi533qX/dK1I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=VaA0X4rtn/LLGoXVw3zdkFQleHLv8CcvCdIFiue0zYrEDnQl6dBSsc5c7bnEcDLOJX
	1Jl9alAFWUW86LF+ukyi3/oVi8czmTkFSgkrQk6ssPrO9qLEdAT7BLnwR28Mjp7MLBCo
	n9qMY6Ke+BZyShvz07bPCXVTSo+AF+tWVvvlY=
MIME-Version: 1.0
Received: by 10.220.118.1 with SMTP id t1mr1053836vcq.246.1308908013572; Fri,
	24 Jun 2011 02:33:33 -0700 (PDT)
Sender: zepini@gmail.com
Received: by 10.220.83.208 with HTTP; Fri, 24 Jun 2011 02:33:33 -0700 (PDT)
In-Reply-To: <4E03B7A3.3080200@gmail.com>
References: <BANLkTikOnfjuu-7z-pYDFQuA-J2gpkUDPg@mail.gmail.com>
	<4E035EF8.8050803@gmail.com>
	<BANLkTinXi9LyQ81hyQxmgJZd4Y121sqtHg@mail.gmail.com>
	<4E039AB8.1050701@gmail.com>
	<BANLkTik3cnia7oJ4-haxbb4kYu2pQGB7Jw@mail.gmail.com>
	<4E03B7A3.3080200@gmail.com>
Date: Fri, 24 Jun 2011 11:33:33 +0200
X-Google-Sender-Auth: 2WRWAP9XGgUpuvpKnQyuf6HiQDY
Message-ID: <BANLkTinkK3yxjxsrkTZMBbECDbr+vGzdLg@mail.gmail.com>
Subject: Re: Contribution: a file loading module
From: Pierre-Nicolas Clauss <pini@tuxfamily.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.220.169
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
X-List-Received-Date: Fri, 24 Jun 2011 09:33:37 -0000

2011/6/24 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 23.06.2011 23:45, Pierre-Nicolas Clauss wrote:
>>> You need to just add a small header to make this kernel
>>> multiboot-compliant (read multiboot header and multiboot kludge)
>> I know, but I have to give up my chainloader if I want to use a
>> multiboot kernel.
> Why? Multiboot specification specifically allows the files to be
> multi-standard (an example is netbsd). You can add the header anywhere
> in the first 8K and this shouldn't affect your own protocol.

Are you saying that :

kernel /my_multiboot_kernel
chainloader /my_chainloader
boot

will load the kernel as per the multiboot header and then call the chainloa=
der ?
does grub guarantee that the kernel will be kept in memory ?

Regards,

--=20
pini

