Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WPFzd-0000ju-6D
	for mharc-grub-devel@gnu.org; Sun, 16 Mar 2014 14:41:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42218)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1WPFzX-0000jd-Ge
	for grub-devel@gnu.org; Sun, 16 Mar 2014 14:41:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1WPFzS-0006Hb-KB
	for grub-devel@gnu.org; Sun, 16 Mar 2014 14:40:59 -0400
Received: from mail-wg0-x230.google.com ([2a00:1450:400c:c00::230]:52467)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1WPFzS-0006HS-CQ
	for grub-devel@gnu.org; Sun, 16 Mar 2014 14:40:54 -0400
Received: by mail-wg0-f48.google.com with SMTP id l18so3889707wgh.7
	for <grub-devel@gnu.org>; Sun, 16 Mar 2014 11:40:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=OKxCfR5VWJLzii2UYR8V1x8zSHjQg/ccVzC3Cpd9J08=;
	b=NDnjcuz7A8G+FvKz6Bk4exPBFrD9zbx3n6N2DMf2FhmHD17GvqPWIiPb4n0KbXmyGA
	n2Ou2CRFb6XC3IfOcBeIM/SSKaTjccIR7BOdCFjhAkKqvorKHPaFKiYiYziq6jQmcoeZ
	+2j4FRhty9DNql1TRoSIzEL86gfhAzPlOUtQpclDf6olVC0eDy5gqNgAF1SeRxSCvTVW
	27sf+gHb9Y7MLXzmxJ5dDN+msWJWbId4z8V8YnpCQc/PPTLBMEbChROCr5wGfKAvLVK2
	0Q0TFvKgpd6CRWU1r1baHldLJbszMaV/hoGrVnbZa/+r0gnBsoRGRBL0BfoING/0tcIK
	O4/w==
X-Received: by 10.180.97.72 with SMTP id dy8mr6312113wib.5.1394995247522;
	Sun, 16 Mar 2014 11:40:47 -0700 (PDT)
Received: from [192.168.10.45] (136.Red-88-21-16.staticIP.rima-tde.net.
	[88.21.16.136])
	by mx.google.com with ESMTPSA id d15sm31562267wjx.0.2014.03.16.11.40.46
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 16 Mar 2014 11:40:46 -0700 (PDT)
Message-ID: <5325F02D.1000806@gmail.com>
Date: Sun, 16 Mar 2014 19:40:45 +0100
From: adrian15 <adrian15sgd@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.3.0
MIME-Version: 1.0
To: Andrey Borzenkov <arvidjaar@gmail.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: How to deal with fatal device seeks?
References: <53253618.6070702@gmail.com>	<5325CBE1.5090302@gmail.com>
	<20140316204341.46f20ebb@opensuse.site>
	<5325DC63.3070405@gmail.com> <5325E7D1.5020100@gmail.com>
In-Reply-To: <5325E7D1.5020100@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::230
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
X-List-Received-Date: Sun, 16 Mar 2014 18:41:04 -0000

I have digged the git log for partition related commits just in case you 
might think that they have something to do with my problem

(From 2.00 release to current head on master branch).

I have tried to filter them. So I have removed the ones related with 
strange table partitions or emulation code.

Here there are the commits:

http://git.savannah.gnu.org/cgit/grub.git/commit/?id=e88f0420b90c2565637962754cc26fa8a4ed9256
http://git.savannah.gnu.org/cgit/grub.git/commit/?id=4bad23a15fc129218f611f51dcb268c246b207f1
http://git.savannah.gnu.org/cgit/grub.git/commit/?id=25fc51a87929262c1cc132bc29cc083ce98f0e0e
http://git.savannah.gnu.org/cgit/grub.git/commit/?id=df6da5a52dc2ec424203c0f8001903435b177fa8
http://git.savannah.gnu.org/cgit/grub.git/commit/?id=b7b78edb1ca05f30dd07ebed4bcb3d5a39aa5358
http://git.savannah.gnu.org/cgit/grub.git/commit/?id=258f43b7d7bf4b03799b6cd3004b5372e082d01b
http://git.savannah.gnu.org/cgit/grub.git/commit/?id=86d08fdb18b0142c1ce1b95db1aae989502956c5


Just hope that you, that deal with GRUB source code every day, can find 
what might be the faulty commit so that I can test that the special 
commit source code and reproduce it (or not to reproduce it).

Thank you for any idea!

adrian15

El 16/03/14 19:05, adrian15 escribió:
> El 16/03/14 18:16, adrian15 escribió:
>> If I try:
>>
>> ls (hd2,msdos5)/
>>
>> from a 2.00-15 system mkrescue image (Super Grub2 Disk 2.00s1-beta6) I
>> get:
>>
>> error: unknown filesystem.
>>
>> So, it's ok, because it is not a fatal error.
>> It would seem that somewhere between 2.00-15 and 2.02~beta2-7 (Debian
>> version) the bug arises.
>>
>> Or maybe the error was before because grub did actually to arise a FATAL
>> error and it didn't.
>
> 2.00-22 does not have the error.
>
> So it narrows the search between 2.00-22 and 2.02~beta2-7.
>
> adrian15
>
>> Thank you for any indication on how to make more tests.
>>
>> adrian15
>

-- 
Support free software. Donate to Super Grub Disk. Apoya el software 
libre. Dona a Super Grub Disk. http://www.supergrubdisk.org/donate/

