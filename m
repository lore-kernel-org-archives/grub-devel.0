Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VaSch-0004Bt-Hq
	for mharc-grub-devel@gnu.org; Sun, 27 Oct 2013 11:51:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60184)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1VaScc-0004BL-6R
	for grub-devel@gnu.org; Sun, 27 Oct 2013 11:51:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1VaScX-00014k-LC
	for grub-devel@gnu.org; Sun, 27 Oct 2013 11:51:22 -0400
Received: from mail-ob0-x236.google.com ([2607:f8b0:4003:c01::236]:39329)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1VaScX-00014g-FU
	for grub-devel@gnu.org; Sun, 27 Oct 2013 11:51:17 -0400
Received: by mail-ob0-f182.google.com with SMTP id wn1so2665501obc.41
	for <grub-devel@gnu.org>; Sun, 27 Oct 2013 08:51:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=8xMaQLsLUmhjUTvYh/jUdqnxjGb2bi6n949TVg+RZRw=;
	b=Vlc+4CJRf7IFMX8+7LKbWTViskHOD52zzdmEEDR5ykCFrfuLkbrIisx7j28xUsVItJ
	AHd3qBKoP9hcGrfr+gxKcOelqYBuddWKPZvsjjEgyqhuQnUAttHI1QRPZd71jS+wQ0cP
	WxySB92yt/BUl0uNz1CkIexOwuKPpQc/zn3XxpLT2efNcQNFSNcTpn2UnkJXxs+qXec6
	++gzRInyyoTdu7AEBV79Tith9zhkqW5W+/S3MuDDAeXZYq2rPcdYolKffFaJfwXV5nlF
	G0ljdYpN5hVHHPh9H+bE8N9gAFCvM72SS88ifXatnUnFd06v/O/MvzT6zzoSbxyU8301
	Pkcw==
X-Received: by 10.182.219.138 with SMTP id po10mr429085obc.58.1382889076037;
	Sun, 27 Oct 2013 08:51:16 -0700 (PDT)
Received: from [192.168.0.75] (cpe-72-178-123-130.satx.res.rr.com.
	[72.178.123.130])
	by mx.google.com with ESMTPSA id rr6sm25306927oeb.0.2013.10.27.08.51.14
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 27 Oct 2013 08:51:15 -0700 (PDT)
Message-ID: <526D3671.2030009@gmail.com>
Date: Sun, 27 Oct 2013 10:51:13 -0500
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:13.0) Gecko/20120628 Firefox/13.0.1 SeaMonkey/2.10.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: BUGS: btrfs multi-device support fixes
References: <526BE17E.1060802@czarc.net> <526BED74.6050502@gmail.com>
	<526C2313.9000703@gmail.com>
	<20131027105404.7bdc8507@opensuse.site>
	<526D2791.9050308@gmail.com>
	<20131027192428.5fe0ef59@opensuse.site>
In-Reply-To: <20131027192428.5fe0ef59@opensuse.site>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::236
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
X-List-Received-Date: Sun, 27 Oct 2013 15:51:26 -0000

Andrey Borzenkov wrote:
> В Sun, 27 Oct 2013 10:47:45 -0400
> Gene Czarcinski <gczarcinski@gmail.com> пишет:
>
>> On 10/27/2013 02:54 AM, Andrey Borzenkov wrote:
>>> В Sat, 26 Oct 2013 16:16:19 -0400
>>> Gene Czarcinski <gczarcinski@gmail.com> пишет:
>>>
>>>> On 10/26/2013 12:27 PM, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
>>>>> Rejected, similar patches is in trunk since some time.
>>>> Thanks.  I was not aware that the problem had been addressed.  Can you
>>>> point me where to look to see what has been addressed?
>>>>
>>> This is commit 588744d0dc655177d5883bdcb8f72ff5160109ed.
>> And that sure looks like something I would expect to see from a git
>> repository!
>>
>> Look, I am not stupid but I sure am confused!  The grub2 website
>> (http://www.gnu.org/software/grub/) says that all grub2 development done
>> through bazaar repository and that you get a copy of the latest grub2
>> source with: |
>>     bzr branch http://bzr.savannah.gnu.org/r/grub/trunk/grub|
>> Well, I tried doing that and all I get is an error saying: "bzr: ERROR:
>> Not a branch:"
>>
>
> That's where website lags behind. GRUB switched to GIT a while ago. See
>
> https://savannah.gnu.org/git/?group=grub
>
> As for web site - I do not know; Vladimir, who can edit this?

I can edit it, but I thought the git site was still under 
development/testing.  Is the url above the best current value?

   -- Bruce


>> Now fedora has a local git repository for grub2 located here:
>> git://pkgs.fedoraproject.org/grub2.git and when I look at what is there
>> I see that the updates (when they come in) appear to be in git format.
>>
>> On other little thing.  I I sent this current message there were TWO bug
>> fixes (TWO patch files).  I well believe that the first one was already
>> in trunk since I had originally reported that problem in January 2013.
>> The reason I reported it again is because it had not been pick up by fedora.
>>
>> However, there is that second bug fix which I only recently found and
>> fixed.  This problem occurs when you have /boot on BTRFS either as a
>> separate subvolume or simply as directory under the root subvolume. In
>> 10_linux, when grub2-probe is call for hint, it returns multi-device
>> hints separated by "\n" which completely screws things up.  The patch is:
>> diff --git a/util/grub-probe.c b/util/grub-probe.c
>> index a46f0b1..dd5de00 100644
>> --- a/util/grub-probe.c
>> +++ b/util/grub-probe.c
>> @@ -543,7 +543,7 @@ probe (const char *path, char **device_names, char
>> delim)
>>              print_full_name (map, dev);
>>              printf ("' ");
>>            }
>> -      printf ("\n");
>> +      printf (" "); /* new-line causes problems for multi-device btrfs
>> volumes */
>>
>>          grub_device_close (dev);
>>          continue;
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>



