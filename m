Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bYu1D-0004fR-QL
	for mharc-grub-devel@gnu.org; Sun, 14 Aug 2016 07:55:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48282)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bYu1B-0004es-FK
	for grub-devel@gnu.org; Sun, 14 Aug 2016 07:55:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bYu15-0004qm-FN
	for grub-devel@gnu.org; Sun, 14 Aug 2016 07:55:52 -0400
Received: from mail-wm0-x22d.google.com ([2a00:1450:400c:c09::22d]:36801)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bYu15-0004qc-8D
	for grub-devel@gnu.org; Sun, 14 Aug 2016 07:55:47 -0400
Received: by mail-wm0-x22d.google.com with SMTP id q128so49101538wma.1
	for <grub-devel@gnu.org>; Sun, 14 Aug 2016 04:55:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=GL4uNKPWsc1DCskDZ+IktGuU+gtNXXGqd6RCZ98llng=;
	b=kX9ktDwO/5OaLPFcw0CpquT8DA6KXsA1P/d/nsRQui5+nvYSdm/PlIZQNmGYg+mcnR
	8h7zsLc6w26hj7Vcicpp3+KWVs45bH9Np8iFOvXrUznR4L42AX0uA1Pg6BsmIzo0R/wl
	ggOsdFH3VQWP+5Zc51aldPGIW1WXJ1fzDadh3H7yt5EN73QWgctnmnvyREomXNSfNnwl
	FTv/AFKdw1GwRNLD/QZrrwaRZHpjZNpxv1V2HsXNeQMYF13Xiehpf7BX3o++AHWMBZZb
	H/nzVjxq8Kb4RCMchhJNNeBAtbc77jnu+3xx16PiplUZsQI+Yu9QlvzolSeiKjkf/c0e
	T+SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=GL4uNKPWsc1DCskDZ+IktGuU+gtNXXGqd6RCZ98llng=;
	b=YTv8HQkzhl1xHpSPW1yYuE9j/znQzifjoqwwgYhJWIity4x0CgtYjvwfYniPM7NqFx
	Mpb3RYpE8ck1ZRru2/4LZt37OKNKTjNUYK0yr4ICAc/uV+etMZ/3yk/VdeozIPbQ583v
	rA9RFLL3Euqf+MjOyk0wMeTgQAjXPlrWsXCMhvfkaLFBt6XguaUZzk9ZGFmvigWsy2Ob
	7U4ylfvb9xLHGDXos0aPcAmdgfpa6DpS3l7iQLdgWs54BsFVz3QK59b3lDpguU3dZ0bM
	fQjAl7dfozIka9NDX25weAgrjVAuHhjjFIOe8QIg5haJqaObzFR0cLIBVxjYvZLvMNNv
	ZytQ==
X-Gm-Message-State: AEkoouuiCddTS8t0uu9Y9cBuruP6fvZ5LH+ssDEN58nXtDquoEFnZZ48NrYUfSC+kBinqQ==
X-Received: by 10.25.5.205 with SMTP id 196mr3711600lff.6.1471175746042;
	Sun, 14 Aug 2016 04:55:46 -0700 (PDT)
Received: from [192.168.1.43] (ppp109-252-91-231.pppoe.spdop.ru.
	[109.252.91.231])
	by smtp.gmail.com with ESMTPSA id 136sm2949622ljj.0.2016.08.14.04.55.44
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 14 Aug 2016 04:55:45 -0700 (PDT)
Subject: Re: Grub module to return partuuid of a device such as (hd0, gpt1) at
	boot time
To: grub-devel@gnu.org
References: <d129b1b3-599f-44d6-42de-00ef93974e4a@gmail.com>
	<21921588586603194286@scdbackup.webframe.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Enigmail-Draft-Status: N1110
Message-ID: <194b639a-3830-4076-f485-ec699a5d188e@gmail.com>
Date: Sun, 14 Aug 2016 14:55:44 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <21921588586603194286@scdbackup.webframe.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22d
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
X-List-Received-Date: Sun, 14 Aug 2016 11:55:54 -0000

14.08.2016 12:09, Thomas Schmitt пишет:
> Hi,
> 
> after having freshly re-read the specs of UEFI and RFC4122,
> here is some nitpicking:
> 
> Steve Kenton wrote:
>>>     3F2504E0-4F89-41D3-9A0C-0305E82C3301
> 
> Andrei Borzenkov wrote:
>> Usually GUIDs are displayed in lower case
> 
> RFC4122 prescribes to read them independently of case, but to produce
> them with lowercase letters.
> 
> 
>> GPT GUID are pretty well defined by UEFI spec which in turn is
>> based on RFC 4122.
> 
> UEFI 2.4 Appendix A claims to be in sync with RFC 4122. But that's
> obviously not true.
> 
> They seem to have evolved in parallel. UEFI only documents the GUID variant
> with MAC address and finely granulated timestamp, which imposes a privacy
> problem. Other sources blame Microsoft for it.
> RFC 4122 describes that variant with different endianness, a pseudo-random
> variant (which about everybody is using), and a variant with crypto-grade
> hash of user input. The abstract of RFC 4122 names Distributed Computing
> Environment by Open Software Foundation as ancestor of its definition.
> 


Randomly checking well known EFI GUID gives Variant 10 (RFC 4122) and
Version 1 (time based) or 4 (randomly generated). Appendix A does not
really tell anything about how GUIDs are actually generated. Version 1
also allows random generated content of Node field instead of MAC. So in
general it looks compliant with RFC with single deviation being byte order.

> While trying to grok the conversion from text format to binary format
> i could not reliably determine where to put the version nibble. RFC 4122
> prescribes big-endian representation of 16 bit "time_hi_and_version",
> whereas UEFI prescribes little-endian "TimeHighAndVersion".
> 

According to UEFI Appendix A it goes into 7-th byte (starting with 0) of
binary representation of EFI GUID.

> uuidgen(1) obviously follows RFC 4122.
> xorriso currently generates them UEFI style but in next release will
> cowardly waste 4 bits of entropy by writing the nibble into both bytes.
> 
> It seems that nobody interprets the entrails of GUIDs but rather everybody
> uses them as opaque byte strings.

Still we need accurate representation (simply to be able to actually
compare/search for GUIDs) and proposed option for xorriso must have
defined semantic. Currently textual representation of UUID/GUID is

uint32-uint16-uint16-rest_as_individual_bytes

So it is pretty much possible to use uuidgen, except internal
representation will differ between RFC4122 and UEFI.

> Nevertheless one has to expect byte swapping to happen when converting
> forth and back between text representation and binary representation
> by using different conversion software.
> 

We have well defined semantic, other conversion software hardly matters
here.

