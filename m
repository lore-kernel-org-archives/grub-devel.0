Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VaTyM-0005DK-A2
	for mharc-grub-devel@gnu.org; Sun, 27 Oct 2013 13:17:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41485)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1VaTyC-0005Ce-2e
	for grub-devel@gnu.org; Sun, 27 Oct 2013 13:17:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1VaTy1-0003pf-Mv
	for grub-devel@gnu.org; Sun, 27 Oct 2013 13:17:44 -0400
Received: from mail-ob0-x22c.google.com ([2607:f8b0:4003:c01::22c]:49113)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1VaTy1-0003pZ-Hx
	for grub-devel@gnu.org; Sun, 27 Oct 2013 13:17:33 -0400
Received: by mail-ob0-f172.google.com with SMTP id gq1so2758816obb.3
	for <grub-devel@gnu.org>; Sun, 27 Oct 2013 10:17:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=WSmmoQg6KtBAK4pzyL0lfcf90tAZNG7Bk9pD0p5J3xM=;
	b=B5wFGlPqppXE+Wg8wFJ9Oic4L0mGxLMwS2BLFxWJfIRTef402A6vRrtZzEOOe4Duyh
	EoPFvagHLzj3Ls75LHcE2lwom6IL30VpfueRUBnO548UA9URpeHS/+30N1CleyC3Dnu/
	yDJXEqKRx8rmrIona8MtG838KKujXGEmKGNKQNRvzLFQX1OREfuI/7cgkY0IHVBnzLIr
	sDkOALZdKjpnvhZhYfTfmjzAV/+Xvd8fuEilMbpAh/sLlWw6y8ycbPNI57e4LkNI3HqG
	Y3nTh7A7ajC7y2CP8lP5BMu/+XNn2Iz9PS8PSXgEGy430Z/348B6njIXq7z9wVxZSViG
	84NQ==
X-Received: by 10.182.72.234 with SMTP id g10mr11404033obv.21.1382894252922;
	Sun, 27 Oct 2013 10:17:32 -0700 (PDT)
Received: from [192.168.0.75] (cpe-72-178-123-130.satx.res.rr.com.
	[72.178.123.130])
	by mx.google.com with ESMTPSA id b5sm20690886obj.8.2013.10.27.10.17.31
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 27 Oct 2013 10:17:32 -0700 (PDT)
Message-ID: <526D4AAA.1000000@gmail.com>
Date: Sun, 27 Oct 2013 12:17:30 -0500
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:13.0) Gecko/20120628 Firefox/13.0.1 SeaMonkey/2.10.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] update grub web page with reference to GIT instead of bzr.
References: <526BE17E.1060802@czarc.net> <526BED74.6050502@gmail.com>
	<526C2313.9000703@gmail.com>
	<20131027105404.7bdc8507@opensuse.site>
	<526D2791.9050308@gmail.com>
	<20131027192428.5fe0ef59@opensuse.site>
	<20131027194646.0b4c8428@opensuse.site> <526D3901.10005@gmail.com>
	<20131027201113.2d33a4ff@opensuse.site>
	<526D3DFF.7080608@gmail.com> <526D461C.4090406@gmail.com>
In-Reply-To: <526D461C.4090406@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22c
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
X-List-Received-Date: Sun, 27 Oct 2013 17:17:52 -0000

Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 27.10.2013 17:23, Bruce Dubbs wrote:
>>
>>>> If you do have commit privs, please do not update the html directly.
>>>>
>>>
>>> I do not know until I try :) Feel free to commit.
>>
>> I'll do that, but would like confirmation.  Vladimir, does this look OK
>> to you?
> Yes, it does. Thanks for taking care of this.

OK, updated.

   -- Bruce


