Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1pfP-0000vR-Jx
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 19:04:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1pfN-0000uX-Ke
	for grub-devel@gnu.org; Sat, 24 Oct 2009 19:04:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1pfI-0000sy-C3
	for grub-devel@gnu.org; Sat, 24 Oct 2009 19:04:56 -0400
Received: from [199.232.76.173] (port=55498 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1pfI-0000sv-7w
	for grub-devel@gnu.org; Sat, 24 Oct 2009 19:04:52 -0400
Received: from fg-out-1718.google.com ([72.14.220.157]:21255)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1N1pfH-0002bI-PK
	for grub-devel@gnu.org; Sat, 24 Oct 2009 19:04:51 -0400
Received: by fg-out-1718.google.com with SMTP id e21so542413fga.12
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 16:04:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=CcGcR6WeBwc6IWhZMmN37qngBdILM61sUqZ8NOtGtYw=;
	b=m2RMJRXW4qmd7QjDQ8sFu6npiGQ6Ie9+/GL9zaWzMG/gy7CXd4Xh1O9peE21AYOXIm
	hHKvtq3WP+NtdhfbXFWXh3nUSR+QybXcEOVDY406Zq0SCetTveHnwuEXcdmrnAMydRTU
	2M1U5tnXFsffIsN9so9WEqTOgg13S3Tyzvduk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=rX/Eloou3ubMYOw4KYu5eK9bRKpcHt+ACh6agRQjB3hmszRluMH3dsqDRLtJjHJC47
	BVP0zDc1+N0UmryodiI1nnpgmcp1hxRVIsEyIsFg777K5bgASZf5Imv6QtgLhINjH+TT
	nU0eyf0XwQBlK57nxjsolnXlvF2Uq/tfS3nns=
Received: by 10.86.173.4 with SMTP id v4mr2156611fge.78.1256425490827;
	Sat, 24 Oct 2009 16:04:50 -0700 (PDT)
Received: from debian.bg45.phnet ([81.62.29.245])
	by mx.google.com with ESMTPS id d4sm7604906fga.11.2009.10.24.16.04.49
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 24 Oct 2009 16:04:49 -0700 (PDT)
Message-ID: <4AE38810.3040707@gmail.com>
Date: Sun, 25 Oct 2009 01:04:48 +0200
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20091022203206.GA6773@thorin> <4AE1C046.8000404@gmail.com>
	<20091024123656.GA28987@thorin>
In-Reply-To: <20091024123656.GA28987@thorin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: bazaar mirror available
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
X-List-Received-Date: Sat, 24 Oct 2009 23:04:57 -0000

Robert Millan wrote:
> On Fri, Oct 23, 2009 at 04:40:06PM +0200, Vladimir 'phcoder' Serbinenko wrote:
>   
>> What's preventing of using it as a main repository? This should allow
>> easy resync
>>     
>
> Historically, it's been very hard for us to reach consensus on which revision
> control system to use.  When we settled on SVN, it happened because we were
> all fed up with CVS, not because it completely satisfied everyone.  In fact,
> it was Bean who proposed it, even if he used GIT himself at the time!
>
> Other developers were unsatisfied with this decision, but chose not to object
> to it just so we could get rid of CVS.
>
> Since a very wide consensus was reached, and it was so hard to archieve it,
> I'm very reluctant to push for Bazaar as our trunk repository unless everyone
> agrees this is what we want.
>
> Personally, I prefer if we did this switch, but I also think SVN does a good
> job at managing a trunk.  I don't mind living with it for the time being.
>
> When I feel something is important, I don't hesitate to use my authority as
> maintainer, but in this case I don't consider it necessary.  That said, if
> I see consensus that we should switch to Bazaar as main repository, I won't
> be the one to stop it.
>
>   
Even though I'm git user and only bzr newbie, now when I started to
learn it I like it and am for its adoption as main repo

-- 
Regards
Vladimir 'phcoder' Serbinenko
Personal git repository: http://repo.or.cz/w/grub2/phcoder.git 



