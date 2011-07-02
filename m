Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qd5wT-0004XQ-Oo
	for mharc-grub-devel@gnu.org; Sat, 02 Jul 2011 15:33:25 -0400
Received: from eggs.gnu.org ([140.186.70.92]:59266)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Qd5wR-0004XJ-Sj
	for grub-devel@gnu.org; Sat, 02 Jul 2011 15:33:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Qd5wQ-000096-Mr
	for grub-devel@gnu.org; Sat, 02 Jul 2011 15:33:23 -0400
Received: from mail-fx0-f52.google.com ([209.85.161.52]:34343)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Qd5wQ-00008w-Fl
	for grub-devel@gnu.org; Sat, 02 Jul 2011 15:33:22 -0400
Received: by fxd18 with SMTP id 18so3719715fxd.39
	for <grub-devel@gnu.org>; Sat, 02 Jul 2011 12:33:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=tiz6avNpiy4NbZU3zd5QDbyq3aH4Juc7fS1UYN0ZWlA=;
	b=worfCG7roCAhPDDH7eJdcsKoNJUBd1VXusqolKSr2xW4ntoOexF3/xy+KRaeBECg4f
	IaV38m35RK7A0PR5x8PLJlUTQQM6uew9/JkNDXT4WFJJUKts5d1FEZ91r4ppTg6XGkWe
	vpBidmKztMKXs64RmTI7/CMx8kMvg0utD8BRg=
Received: by 10.223.21.219 with SMTP id k27mr388813fab.54.1309635201535;
	Sat, 02 Jul 2011 12:33:21 -0700 (PDT)
Received: from [192.168.1.50] (c2433-1-88-160-112-182.fbx.proxad.net
	[88.160.112.182])
	by mx.google.com with ESMTPS id j23sm3288489fai.39.2011.07.02.12.33.19
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 02 Jul 2011 12:33:20 -0700 (PDT)
Message-ID: <4E0F727F.6000004@gmail.com>
Date: Sat, 02 Jul 2011 21:33:19 +0200
From: =?UTF-8?B?R3LDqWdvaXJlIFN1dHJl?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.17) Gecko/20110606 Iceowl/1.0b2 Icedove/3.1.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Source grub-mkconfig_lib in ${libdir}/@PACKAGE@
References: <4E0F0D34.4030500@gmail.com> <4E0F16C0.1020303@gmail.com>
In-Reply-To: <4E0F16C0.1020303@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.52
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
X-List-Received-Date: Sat, 02 Jul 2011 19:33:24 -0000

On 07/02/2011 03:01 PM, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 02.07.2011 14:21, Grégoire Sutre wrote:
>> Hi,
>>
>> The file grub-mkconfig_lib is installed in $(pkglibdir), which is
>> defined (by automake) as:
>>
>> pkglibdir = $(libdir)/@PACKAGE@
>>
> go ahead

Thanks. It's committed.

Grégoire

