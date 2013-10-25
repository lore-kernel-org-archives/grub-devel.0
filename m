Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VZjtK-0007hc-WA
	for mharc-grub-devel@gnu.org; Fri, 25 Oct 2013 12:05:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33291)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1VZjtE-0007hQ-EK
	for grub-devel@gnu.org; Fri, 25 Oct 2013 12:05:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1VZjt9-0003Gl-4A
	for grub-devel@gnu.org; Fri, 25 Oct 2013 12:05:32 -0400
Received: from out4-smtp.messagingengine.com ([66.111.4.28]:59906)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1VZjt8-0003Ga-TS
	for grub-devel@gnu.org; Fri, 25 Oct 2013 12:05:27 -0400
Received: from compute2.internal (compute2.nyi.mail.srv.osa [10.202.2.42])
	by gateway1.nyi.mail.srv.osa (Postfix) with ESMTP id EE5F621488;
	Fri, 25 Oct 2013 12:05:24 -0400 (EDT)
Received: from frontend1 ([10.202.2.160])
	by compute2.internal (MEProxy); Fri, 25 Oct 2013 12:05:24 -0400
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=
	messagingengine.com; h=message-id:date:from:mime-version:to
	:subject:references:in-reply-to:content-type
	:content-transfer-encoding; s=smtpout; bh=tYE9cLc8DUS4nyHPp1R+uA
	PUtoI=; b=OBeIELJNjLG/sN3h2WpOiz0oNAy+Uzi0NPNm70kNNGBQfMk+48TIkz
	MoKAUJDNECiZcijt3wdhGAg4gIhsi72ywWRyfSD+d3NNa6dAmG7BrJjoMQ0uuwd9
	xCnqCbM5XaEXnWxqDeJcdkXo8ebDU9GYpVDFVb7hwbO2Dgdp0R0Dw=
X-Sasl-enc: iLcDh1lX554DUItaGqamq2qajYoonn0MUfeA30svfwHp 1382717124
Received: from [192.168.1.101] (unknown [66.189.34.122])
	by mail.messagingengine.com (Postfix) with ESMTPA id A5B9FC00E83;
	Fri, 25 Oct 2013 12:05:24 -0400 (EDT)
Message-ID: <526A96C4.8030700@isaac.cedarswampstudios.org>
Date: Fri, 25 Oct 2013 12:05:24 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Thunderbird/24.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Experiments with git. Hold your commits for today
References: <5266467F.2060508@gmail.com> <5266C2CB.3000202@gmail.com>
In-Reply-To: <5266C2CB.3000202@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.111.4.28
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
X-List-Received-Date: Fri, 25 Oct 2013 16:05:38 -0000

On 10/22/2013 02:24 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 22.10.2013 11:33, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> As was discussed previously, move to git is generally considered
>> positive with noone opposing it strongly. So I'll try to do the move.
>> 5405 is the latest currect revision. I back up the whole bzr repo
>> including personal branches. After this I'll attempt to do git.
>> Depending on results I'll either move forward or rollback.
>>
> GIT repo is up and running now it's main repo. You can commit your
> patches to it. Keep a copy of any patch you commit in case I have to
> reimport repository.

Where is the new Git repo?  The download page is now out of date:
https://www.gnu.org/software/grub/grub-download.html

Thanks,
-Isaac


