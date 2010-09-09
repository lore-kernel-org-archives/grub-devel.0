Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtwxG-0000s5-Tf
	for mharc-grub-devel@gnu.org; Fri, 10 Sep 2010 02:19:22 -0400
Received: from [140.186.70.92] (port=45668 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtwxD-0000rP-Vg
	for grub-devel@gnu.org; Fri, 10 Sep 2010 02:19:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OtwxC-0005J2-VV
	for grub-devel@gnu.org; Fri, 10 Sep 2010 02:19:19 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:37200)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OtwxC-0005Io-RR
	for grub-devel@gnu.org; Fri, 10 Sep 2010 02:19:18 -0400
Received: by wyb36 with SMTP id 36so2810979wyb.0
	for <grub-devel@gnu.org>; Thu, 09 Sep 2010 23:19:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=tlLO1u04QXDg6VCUbXDeG14y5MIXvzNeAzPxdyxt5lA=;
	b=sUUYizhLAgb6bKf+ffkJt7zdhGKeNdn45TkMonEPiMkpYaVq+6MMf7EGkpvx4iJuTT
	uy0NnSfD/4TA21lR6m7+ZtBce7XxBZRq4+fZK8T6tnl+NqYZFvhoIHk4Hl08ZklCVAqQ
	POp66elQNpdiVY4o9JlSge8MMy6SEFnVYNex8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=evt8ZvHM+1RPVC2K9wLaeSSObHRDUxlntYxBQYF1LiYS1dVAF9mWkughli8AMDdD9M
	g75igTVk+vAbZN5w9VRmbmt73prVzTl75S9v8aCElhi+3OgDoWSoLEbUfGDecRsB8lEP
	Bz2tzOHIemmscFsrX96NrZit9HdnVL9tJ6IXc=
Received: by 10.227.157.138 with SMTP id b10mr541703wbx.13.1284099555337;
	Thu, 09 Sep 2010 23:19:15 -0700 (PDT)
Received: from debian.yeeloong.phnet (vig38-2-82-225-223-122.fbx.proxad.net
	[82.225.223.122])
	by mx.google.com with ESMTPS id b23sm1907577wbb.22.2010.09.09.23.19.11
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 09 Sep 2010 23:19:13 -0700 (PDT)
Message-ID: <4C888407.6050405@gmail.com>
Date: Thu, 09 Sep 2010 08:51:51 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux mips64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20100907234220.54cf8040@gmail.com>	<AANLkTimQiGZarAOki_GNeipJLzkxd_dF3Gqu-=3c_Ypw@mail.gmail.com>	<AANLkTikkOJAJftfOxj2U=UBJWuYjVri+gfLeU0v4NrxM@mail.gmail.com>	<20100908194745.3960661e@gmail.com>
	<4C8813AB.4070206@gmail.com>	<20100908200020.676f739a@gmail.com>
	<AANLkTi=uzvp9aTapNfG4O_3a-bY3Gx8ws6fzc2QjUch=@mail.gmail.com>
In-Reply-To: <AANLkTi=uzvp9aTapNfG4O_3a-bY3Gx8ws6fzc2QjUch=@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: LiveCD bootloader
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 10 Sep 2010 06:19:21 -0000

On 09/09/10 03:33, Brendan Trotter wrote:
> Hi,
>
> On Thu, Sep 9, 2010 at 8:30 AM, Teresa e Junior<teresaejunior@gmail.com>  wrote:
>    
>> What do you mean with that? Let us suppose, I set:
>>
>> GRUB_GFXMODE=1280x800,1024x768,640x480
>>
>> and if the hardware supports the first, it will use the first, and so
>> forth?
>>      
> Not all of my previous assumptions were obsolete (and this time I
> checked the source code for GRUB2 to make sure).
>
> If the video card and software supports the first video mode then GRUB
> will use the first video mode; regardless of whether or not the
> monitor itself supports the video mode.
>    
GRUB uses VBE on real hardware (I have some intelfb code but it's not 
functional yet), in this case it's VBE responsibility to verify monitor 
capabilities. Even having EDID without knowing the card characteristics 
you can't really check it since card itself may perform 
post-transformations like stretching or splitting the image among monitors.
> This means that: for the monitors I have here; for the newest 3 (LCD)
> monitors you'll get 1280x800 and it will work fine (although probably
> a little blurry due to not using the native resolution of any of the
> monitor's); for the largest CRT you'll probably get a squashed image
> that might still be readable (within the monitors maximum frequency,
> but unsupported aspect ratio); for the next CRT you'll get a black
> screen with an error message from the on screen display; for the next
> 2 CRTs you'll get an unreadable (flickering/rolling) mess; and for the
> last monitor (a very old CRT) you'll probably cause permanent damage.
>
>
> Cheers,
>
> Brendan
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>    


-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


