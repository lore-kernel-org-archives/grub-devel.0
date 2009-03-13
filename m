Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LiB3N-0004To-34
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2009 13:20:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LiB3J-0004TA-JH
	for grub-devel@gnu.org; Fri, 13 Mar 2009 13:20:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LiB3E-0004Sf-Jt
	for grub-devel@gnu.org; Fri, 13 Mar 2009 13:20:08 -0400
Received: from [199.232.76.173] (port=49947 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LiB3E-0004Sc-Ge
	for grub-devel@gnu.org; Fri, 13 Mar 2009 13:20:04 -0400
Received: from mail-bw0-f172.google.com ([209.85.218.172]:51613)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LiB3E-0002M0-4O
	for grub-devel@gnu.org; Fri, 13 Mar 2009 13:20:04 -0400
Received: by bwz20 with SMTP id 20so2796187bwz.42
	for <grub-devel@gnu.org>; Fri, 13 Mar 2009 10:20:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=F0WgQIwpn11/N+Hs2EdzhQAS6KaHBLg+e/c0yzd4sW0=;
	b=w70yoJ70lupXAjNEfuTDt1X1unKYlwOiuqZBQJ+Sfz1VTToOmubTJbDvVbcSo6zNln
	M4IxE5XJA42ufZgtnh0IPCWRS1EvAzcWfLNlYpYiwAWCFztDeMWhCLNW9Wj7FoouxB64
	2MQOR4tLAbbiDzzBpuk1g21/mJvvCtLnlFgFk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=SHjQH4gIpQiYZhia4imi/pA2y54vsWZ53UexTc8ztlmIDhKUuYOCHQ8+jf+L2S05W9
	JTWdcJIoRa0wgKTcRG0bCYTzP297Ig0GRJdGtIvIYoRi9sdSRLd17Mpxye3U95kt1mUI
	aHT7S5Rb7JM64uLAswZmhwn2cptz4CYdBgP3I=
Received: by 10.103.227.10 with SMTP id e10mr720435mur.30.1236964802546;
	Fri, 13 Mar 2009 10:20:02 -0700 (PDT)
Received: from ?192.168.1.2? (76-169.3-85.cust.bluewin.ch [85.3.169.76])
	by mx.google.com with ESMTPS id i5sm4105493mue.43.2009.03.13.10.20.01
	(version=SSLv3 cipher=RC4-MD5); Fri, 13 Mar 2009 10:20:02 -0700 (PDT)
Message-ID: <49BA95C0.2030702@gmail.com>
Date: Fri, 13 Mar 2009 18:20:00 +0100
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.19 (X11/20090105)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <gp6th0$qlr$1@ger.gmane.org>
	<gp6u7p$sc8$1@ger.gmane.org>	<48f46e890903101858k73ca6673qc56dac25fad8d0d0@mail.gmail.com>	<gp8k24$d44$1@ger.gmane.org>
	<gp9d0l$ad1$1@ger.gmane.org>	<gp9emh$f30$1@ger.gmane.org>
	<49B83E6B.1040300@gmail.com>	<gp9f95$f30$3@ger.gmane.org>	<48f46e890903111917o204a235s7dd808c79f3c184f@mail.gmail.com>	<gpb6mm$579$1@ger.gmane.org>	<48f46e890903130359r2a8eda3enff50f2db108c7174@mail.gmail.com>	<gpdqek$qbs$1@ger.gmane.org>
	<49BA7E18.8080509@gmail.com> <gpe129$jk9$1@ger.gmane.org>
In-Reply-To: <gpe129$jk9$1@ger.gmane.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Boot delay when using grub.efi on Mac Mini
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 13 Mar 2009 17:20:10 -0000

Apple says that booting from msdos partition is unsupported, however 
I've reports of people successfully doing so
Grant Edwards wrote:
> On 2009-03-13, phcoder <phcoder@gmail.com> wrote:
> 
>> Have you tried booting from hfs+ on msdos?
> 
> Actually I haven't.  I found multiple postings in various
> places saying that Mac firmware would only boot from USB drives
> if they were GPT partitioned, so I never bothered to try it.
> 
> I'll give that a try as well.
> 


-- 

Regards
Vladimir 'phcoder' Serbinenko


