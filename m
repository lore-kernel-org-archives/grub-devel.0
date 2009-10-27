Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N2tdR-0007nn-VE
	for mharc-grub-devel@gnu.org; Tue, 27 Oct 2009 17:31:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N2tdP-0007n6-R9
	for grub-devel@gnu.org; Tue, 27 Oct 2009 17:31:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N2tdL-0007ln-2t
	for grub-devel@gnu.org; Tue, 27 Oct 2009 17:31:19 -0400
Received: from [199.232.76.173] (port=36908 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N2tdK-0007lY-RD
	for grub-devel@gnu.org; Tue, 27 Oct 2009 17:31:14 -0400
Received: from mail-ew0-f228.google.com ([209.85.219.228]:56396)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1N2tdK-0006Hx-Bf
	for grub-devel@gnu.org; Tue, 27 Oct 2009 17:31:14 -0400
Received: by ewy28 with SMTP id 28so178680ewy.42
	for <grub-devel@gnu.org>; Tue, 27 Oct 2009 14:31:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=2QZTg+DKapZZAQ5QoVfHX4PTIZcg3S2frIfxnLyxfxU=;
	b=U8L0uXMcvix51HrUxH2fH34KFQTTDc+EGJtoMzlcGny0NBnFjBLc7MmX3LGeAWlgZ4
	z4czXqpn9JP9oMAE7LUYSM7cb1ge2ruUI1JGlniN5JbLGSfWbwABTtJU9FjEhSG17DT9
	3JZ9hukoMWtMutQtH7eqVVhHDQEhdJ2xhiV6Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=UeuNT2uONbeJyE6iufkjsmDggivF1bC9dLLFozxJRDvjIjzjZPH4QwppiHG7ROU49W
	cpE8//z7gapyCsc+39fwx0E2ii3jtyUYN2ZX2HMefmvvhFCOec0AFmD5KE8qPIEgvEHD
	rxyI0e3D16nDXV0afKRbBJKI7AQub12/GsMRg=
Received: by 10.216.87.136 with SMTP id y8mr1192611wee.43.1256679072194;
	Tue, 27 Oct 2009 14:31:12 -0700 (PDT)
Received: from debian.bg45.phnet (gprs25.swisscom-mobile.ch [193.247.250.25])
	by mx.google.com with ESMTPS id 10sm10965913eyd.6.2009.10.27.14.31.10
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 27 Oct 2009 14:31:11 -0700 (PDT)
Message-ID: <4AE7669B.4060900@gmail.com>
Date: Tue, 27 Oct 2009 22:31:07 +0100
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980910251400g5b308f8akb97997fc9edd1dc5@mail.gmail.com>	<4AE4C13A.3000202@gmail.com>
	<ca0f59980910252113q1e9a4858w7d8f604819e224f9@mail.gmail.com>
In-Reply-To: <ca0f59980910252113q1e9a4858w7d8f604819e224f9@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: My personal repository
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
X-List-Received-Date: Tue, 27 Oct 2009 21:31:20 -0000

Bean wrote:
> On Mon, Oct 26, 2009 at 5:20 AM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>   
>> Bean wrote:
>>     
>>> Hi,
>>>
>>> I have switched from git to bzr, the repository is moved from github
>>> to launchpad:
>>>
>>> https://launchpad.net/burg
>>>
>>>
>>>       
>> Hello.Would you consider using bzr.sv.gnu.org rather than launchpad for
>> this? This would make collaboration easier. In fact I'm interested in
>> merging your changes that are usable into experimental
>>     
>
> Hi,
>
> I choose launchpad as it supports to build ppa binary package. bzr can
> pull code from different domain so launchpad should be no different
> than savannah.
>
>   
Could you then at least send me the notifications for features you think
are reasonably ok for experimental? Not having it on same repo makes it
more difficult for me to have an overview. I will be unavailable for
about a week starting from Thursday. Could you prepare a list of what I
should look at for the weekend of 7th November?


-- 
Regards
Vladimir 'phcoder' Serbinenko
Personal git repository: http://repo.or.cz/w/grub2/phcoder.git 



