Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ecT2i-0008Gx-Tl
	for mharc-grub-devel@gnu.org; Fri, 19 Jan 2018 04:33:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39497)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <javierm@redhat.com>) id 1ecT2e-0008Fd-Pt
	for grub-devel@gnu.org; Fri, 19 Jan 2018 04:32:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <javierm@redhat.com>) id 1ecT2b-0002Sg-Mh
	for grub-devel@gnu.org; Fri, 19 Jan 2018 04:32:56 -0500
Received: from mail-wm0-f51.google.com ([74.125.82.51]:46229)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <javierm@redhat.com>) id 1ecT2b-0002Qs-Fl
	for grub-devel@gnu.org; Fri, 19 Jan 2018 04:32:53 -0500
Received: by mail-wm0-f51.google.com with SMTP id 143so2063205wma.5
	for <grub-devel@gnu.org>; Fri, 19 Jan 2018 01:32:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=B8RlOZo3OF0XGnu1jo4f3yu6iw85FwkDkPbXww4UETY=;
	b=BCE3ebgMTYAe02BmWQMH7DY1jWq57rAaz5Y2Ty+t44Od1FaTU6L201rCm8GwAZlSGP
	Fe/TuoH86+FxrvvHxur/n4UyrpyZuaOyecR5IoPG4wzi+U4M635mv16OUonDZqm6p1c8
	67kK94BNgqaycycFx0ZWJQDRYn4OTebPUtPbk0uYvaNTPWBgLwEfN+8S9BZ5Ho6EdFH5
	ovPuysR6e6u0QL8hhVYfD2mWHZiBgmcUk9F+POw5IiR8vzRPg+tBO0SrK8ZPDGdKSZ1D
	KBokvnOWcoA/9aOk8m+a8k1FGzf6FAx7VI2Yog9krTuhdLFqpkbGxGk4FyawuzVlciCT
	TUYg==
X-Gm-Message-State: AKwxytfGFLmr15hC4wCu5vEUUexvFCgr/3nKPdCaKN3nQO7vSDbE6u10
	kFfdIpsYZskq5QOIC4Zpc9f3tA==
X-Google-Smtp-Source: ACJfBovjYFuIjiEp2qq3YIT2T+b9Pic2sO/hiGiCvrFttisH468jmTp0fzPL2j1VOkWEcHdmkF55yg==
X-Received: by 10.80.214.8 with SMTP id x8mr12094098edi.129.1516354371010;
	Fri, 19 Jan 2018 01:32:51 -0800 (PST)
Received: from [192.168.1.13] ([90.77.100.34])
	by smtp.gmail.com with ESMTPSA id
	x18sm5659928edb.89.2018.01.19.01.32.49
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 19 Jan 2018 01:32:50 -0800 (PST)
Subject: Re: Add TPM measured boot support
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>, mjg59@srcf.ucam.org
Cc: keng-yu.lin@hpe.com, leif.lindholm@linaro.org,
	Peter Jones <pjones@redhat.com>
References: <20170705211957.116885-1-mjg59@google.com>
	<20170720224111.GA5619@srcf.ucam.org>
	<20170721143216.GA861@router-fw-old.local.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <a26e90ca-430a-ad96-81fe-d78b2a638352@redhat.com>
Date: Fri, 19 Jan 2018 10:32:49 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.0
MIME-Version: 1.0
In-Reply-To: <20170721143216.GA861@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.51
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Jan 2018 09:32:58 -0000

On 07/21/2017 04:32 PM, Daniel Kiper wrote:
> On Thu, Jul 20, 2017 at 11:41:11PM +0100, Matthew Garrett wrote:
>> On Wed, Jul 05, 2017 at 02:19:55PM -0700, Matthew Garrett wrote:
>>> This patchset extends the verifier framework to support verifying commands
>>> executed by Grub, and makes use of this to add support for measuring files
>>> and commands executed by grub into the TPM on UEFI-based systems.
>>
>> Any feedback on this? Vladimir, are you planning on merging your
> 
> Will take a look next week (well, I was going to do some review this
> week but still recovering after Xen conference). Sorry for delays.
>
>> verifier branch?
>
> Yes, we are going to merge this. Though we are still discussing some details.
> Please be patient...
>

Any update on this series? I see that even the verifier framework hasn't
been merged yet.

> Daniel
> 

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat

