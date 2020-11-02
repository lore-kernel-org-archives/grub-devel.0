Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kZWIw-0000gH-A6
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2020 04:39:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:47324)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jgross@suse.com>) id 1kZWIu-0000g9-NA
 for grub-devel@gnu.org; Mon, 02 Nov 2020 04:39:08 -0500
Received: from mx2.suse.de ([195.135.220.15]:51026)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jgross@suse.com>) id 1kZWIp-0002xO-UN
 for grub-devel@gnu.org; Mon, 02 Nov 2020 04:39:08 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
 t=1604309941;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=5YQROfRAbjUAaOC2AvOKVQ9whjckCp3r7hqP5V4Pucc=;
 b=sA6gWjibsZ2JWWfm8iQP07rWsTE3WoElbBkNdIsDnLpZ0G8SDFpdV/PfA84EIceXiamnXe
 pDG4MxXmkQh1izB6JAmqq/AzW7astNQqVq86gPFT1e3zON8q3l6/wGSZ78RaS6wZPP4QUH
 Q6eVmE5sCshhgcia7prvMogLsaTqBWo=
Received: from relay2.suse.de (unknown [195.135.221.27])
 by mx2.suse.de (Postfix) with ESMTP id 85AF8AE08;
 Mon,  2 Nov 2020 09:39:01 +0000 (UTC)
Subject: Re: Grub xen_pvh platform does not seem to support uncompressed
 kernels
To: Andy Smith <andy@strugglers.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 xen-users <xen-users@lists.xenproject.org>
References: <20201102062258.GN16003@bitfolk.com>
 <5b764199-29de-70ef-ea68-971737caaa70@suse.com>
 <20201102082723.GO16003@bitfolk.com>
 <36bff1d3-59e0-3098-d7c9-bc64e7bcf490@suse.com>
 <20201102091710.GQ16003@bitfolk.com>
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Message-ID: <b26053f0-41f3-6a68-70f7-a3b0431bcf9e@suse.com>
Date: Mon, 2 Nov 2020 10:39:00 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.0
MIME-Version: 1.0
In-Reply-To: <20201102091710.GQ16003@bitfolk.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=195.135.220.15; envelope-from=jgross@suse.com;
 helo=mx2.suse.de
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/11/02 00:21:37
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x (no timestamps) [generic]
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 02 Nov 2020 09:39:08 -0000

On 02.11.20 10:17, Andy Smith wrote:
> Hi,
> 
> On Mon, Nov 02, 2020 at 09:43:06AM +0100, Jürgen Groß wrote:
>> On 02.11.20 09:27, Andy Smith wrote:
>>> The decompressed kernel is generated like this:
>>>
>>> # extract-vmlinux /boot/vmlinuz-5.4.0-52-generic > /boot/vmlinuz-5.4.0-52-generic-decompressed
>>>
>>> The decompressed kernel does boot when presented to the hypervisor
>>> directly, i.e. no grub, directly listed in guest config file.
>>>
>>> I don't have an HVM test setup right now so am unable to test that,
>>> but I suppose we can assume it will fail as the problem is in the
>>> standard grub loading functions.
>>>
>>> So, is this a bug? Grub should be able to boot uncompressed kernels,
>>> shouldn't it?
>>
>> As long as the boot entry code is included in this kernel, yes.
> 
> I actually think now that the output of extract-vmlinux lacks
> something and I further suspect that if I would use a vmlinux file
> from within a kernel build tree it would be fine.
> 
> In which case this is not an issue for grub or xen, and only for
> those of us employing hacks based around extract-vmlinux.
> 
> Apologies for the distraction!

No need to apologize.

We should really think about adding lz4 decompression support to grub
for being able to use lz4 compressed kernels with pvgrub.


Juergen

