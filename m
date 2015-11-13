Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZxHJk-0008IZ-4N
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2015 11:35:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44521)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZxHJc-0008IF-3y
	for grub-devel@gnu.org; Fri, 13 Nov 2015 11:35:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZxHJX-00038w-Tz
	for grub-devel@gnu.org; Fri, 13 Nov 2015 11:35:08 -0500
Received: from mail-lb0-x22b.google.com ([2a00:1450:4010:c04::22b]:36011)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZxHJX-00038f-N5
	for grub-devel@gnu.org; Fri, 13 Nov 2015 11:35:03 -0500
Received: by lbblt2 with SMTP id lt2so57149708lbb.3
	for <grub-devel@gnu.org>; Fri, 13 Nov 2015 08:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-type:content-transfer-encoding;
	bh=aR7Nh3knAprRWyTJTs+DVNilJX2Tn5SAu8nm1vfapiM=;
	b=YkUFlk1xDO6qDVLNN570hOu3dIi7ky8j6Rpj8WjlLxUKHaEVCVRi+iGp1Hv8Ra4HuQ
	bWFwIaGxQ7xNZ+J/pgRCa3G9zV8gBrdu0BZfNdZIPP25RAOf0/5726sS5PszJj/bbolc
	z2BAeUpFwRwr4OX9Nuarz46y9WqrWZ+ufKzisKw5OUgtqzDlYndeK/X0Ze7ufwZDsXpn
	zevZRquMrp8XJx/2XpvMghG5LwBI2+CBj3QGspxQaF/SPFG6Y/IC4YvpIovcY/EsSy3H
	QONex7lZZifYEJ1HvVFM850wHMBDFEsfrECIm4djaNL5qoHYwZ+0SS1QpswUowsIfGmR
	D+EQ==
X-Received: by 10.112.200.40 with SMTP id jp8mr10940589lbc.104.1447432498717; 
	Fri, 13 Nov 2015 08:34:58 -0800 (PST)
Received: from [192.168.1.41] (ppp91-76-25-247.pppoe.mtu-net.ru.
	[91.76.25.247]) by smtp.gmail.com with ESMTPSA id
	ea3sm1194409lbc.18.2015.11.13.08.34.56
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 13 Nov 2015 08:34:56 -0800 (PST)
Subject: Re: [PATCH] efinet: check for broken firmware
To: Josef Bacik <jbacik@fb.com>,
	Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <1447366056-3328165-1-git-send-email-jbacik@fb.com>
	<CAA91j0ULpi0EknUBRnPNDm+wNTKoTgYyakJeA+MTjxc_q55_AQ@mail.gmail.com>
	<5645F3F9.7030405@fb.com>
	<CAEaD8JMFVVzGr+5AumEa-UcyKVY7+fPgONciZDoPnR9_xKww9w@mail.gmail.com>
	<CAA91j0V0H6Tq1_-sbRgCEFzFpZ6y48F71vZFRCHnNKEZ8itmrw@mail.gmail.com>
	<56460749.9050404@fb.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <5646112F.2030606@gmail.com>
Date: Fri, 13 Nov 2015 19:34:55 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.3.0
MIME-Version: 1.0
In-Reply-To: <56460749.9050404@fb.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22b
Cc: The development of GRUB 2 <grub-devel@gnu.org>, kernel-team@fb.com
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
X-List-Received-Date: Fri, 13 Nov 2015 16:35:14 -0000

13.11.2015 18:52, Josef Bacik пишет:
> On 11/13/2015 09:39 AM, Andrei Borzenkov wrote:
>> On Fri, Nov 13, 2015 at 5:38 PM, Vladimir 'phcoder' Serbinenko
>> <phcoder@gmail.com> wrote:
>>> Please try the patch currently used in Solaris flavour of GRUB. I
>>> think of
>>> upstreaming their mnp driver
>>
>>
>> where can we get it?
>>
>
> It is in part2 of the solaris source code here
>
> http://www.oracle.com/technetwork/opensource/systems-solaris-1562786.html

Ah, I was not aware of this. Thanks!

>
> You're welcome, I just saved you a 1.9 gig download of part 1 ;),
>

Sure, much appreciated.

