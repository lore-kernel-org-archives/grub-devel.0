Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QQjy1-0006Mo-UQ
	for mharc-grub-devel@gnu.org; Sun, 29 May 2011 13:39:57 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33260)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1QQjxz-0006Lo-GB
	for grub-devel@gnu.org; Sun, 29 May 2011 13:39:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1QQjxy-0008Ec-K0
	for grub-devel@gnu.org; Sun, 29 May 2011 13:39:55 -0400
Received: from mail-yx0-f169.google.com ([209.85.213.169]:52245)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1QQjxy-0008EY-FS
	for grub-devel@gnu.org; Sun, 29 May 2011 13:39:54 -0400
Received: by yxt33 with SMTP id 33so1672957yxt.0
	for <grub-devel@gnu.org>; Sun, 29 May 2011 10:39:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:content-type
	:content-transfer-encoding;
	bh=+EZrt1jmYoXzNRwrsDQcfx/u67x/ASefbMhFTC9QTkg=;
	b=cv1Rx/F+S0C2pcMKTc0eoifNPF7X1/m5hRd3oWjFi8qOAg9r4P/xqx13VVqpZkbZSO
	Vcv7yaExKdZVibv6zREGuL/gft2jOnBTiC+en67XyyYK51Ha4DYJrTKD3S5Ytidr32H7
	djXrc8ImC9nS3OyzdFE2P3Tb/3DbOqac2eu5E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=TJuQeqmAJvuicyME4mE84LHlX/UuFfQSmiVlwMg4090vopuorG5h56cooguN5Qfuqy
	+mSITRKr77/kS2HlS/62SZ4Buh06E9Ce4xnuFv6xy3dA85jOotL74LB2RGs8ujDs9VC2
	Y9dHurigqsftbwzbjEu5qCaKCgFDYx0E92Tfw=
Received: by 10.150.191.5 with SMTP id o5mr3467994ybf.124.1306690792017;
	Sun, 29 May 2011 10:39:52 -0700 (PDT)
Received: from [192.168.0.75] (cpe-72-181-111-242.satx.res.rr.com
	[72.181.111.242])
	by mx.google.com with ESMTPS id y17sm1596698yby.11.2011.05.29.10.39.50
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 29 May 2011 10:39:51 -0700 (PDT)
Message-ID: <4DE284E6.8060308@gmail.com>
Date: Sun, 29 May 2011 12:39:50 -0500
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Change download URL on grub web site
References: <BANLkTinGQ2oTAGjyNFH5_m8zAf5DxOY+QQ@mail.gmail.com>	<4DE25F32.80205@gmail.com>
	<BANLkTima-AgzPAcO6UwFCt9PVZfVh6DCXg@mail.gmail.com>
In-Reply-To: <BANLkTima-AgzPAcO6UwFCt9PVZfVh6DCXg@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.213.169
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
X-List-Received-Date: Sun, 29 May 2011 17:39:56 -0000

KESHAV P.R. wrote:
> On Sun, May 29, 2011 at 20:28, Bruce Dubbs <bruce.dubbs@gmail.com> wrote:
>> Metatech wrote:
>>> Hello,
>>>
>>> Please change the download URL for grub.
>>> On page
>>> http://www.gnu.org/software/grub/grub-download.en.html
>>> it still links to
>>> ftp://alpha.gnu.org/gnu/grub/
>>> and it should now point to the new URL :
>>> ftp://ftp.gnu.org/gnu/grub/
>> OK, done. Â Thanks for the reminder.
>> Â -- Bruce
>>
> 
> Seems like even the GRUB Manual need to be changed -
> http://www.gnu.org/software/grub/manual/grub.html#Obtaining-and-Building-GRUB
> . It shows ftp://alpha.gnu.org/gnu/grub/grub-1.99.tar.gz instead of
> ftp://ftp.gnu.org/gnu/grub/grub-1.99.tar.gz .

I don't do the manual, but I'll send a reminder.

   -- Bruce

