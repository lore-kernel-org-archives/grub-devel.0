Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fIdfi-0005jY-JK
	for mharc-grub-devel@gnu.org; Tue, 15 May 2018 13:23:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44188)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fIdff-0005ip-Ij
	for grub-devel@gnu.org; Tue, 15 May 2018 13:23:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fIdfa-0002fs-K1
	for grub-devel@gnu.org; Tue, 15 May 2018 13:23:31 -0400
Received: from mail-wr0-x242.google.com ([2a00:1450:400c:c0c::242]:36774)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fIdfa-0002fO-By
	for grub-devel@gnu.org; Tue, 15 May 2018 13:23:26 -0400
Received: by mail-wr0-x242.google.com with SMTP id p4-v6so979420wrh.3
	for <grub-devel@gnu.org>; Tue, 15 May 2018 10:23:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=reply-to:subject:to:references:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-language:content-transfer-encoding;
	bh=nHZyzhUEaNNN2nRDgKWWP0RmfzwCVfas6f8KXRihQOM=;
	b=j7QYd9hH1Xj6kZiJ6CVxo7oo9a5m+vUny9/3UGrm2hdA32YY7RU88GW2r5ecsX7fw0
	uPOtbuvFbdQ0EiwgU1/nKDqHZTTiWWxdpOvDpbAQoPhppMsW8IIr4RdI3iiVfOl0EdRG
	7QsnKx/h0JOORSKuLmeXqoFAev4y64qesx2QYq5C/T3tmCGgFLfbmWZht4djf8Z2IkpJ
	bTIdeqhghqbqY0aINN7e+dW2X+jqfy6LA5cXCDOA4F9m4RK2wiWfEdCl5HbJVsBJ01j7
	O6+x8RAsuXWMHJCc2USnhJGZ8jvWY74ILR8Z/ioWLQo6i3shgSU7lrY2Z43e6izYolTQ
	sxSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:reply-to:subject:to:references:from:message-id
	:date:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=nHZyzhUEaNNN2nRDgKWWP0RmfzwCVfas6f8KXRihQOM=;
	b=qnTcZOYxgYCFhPDf3Xb9en3L83WC64Eqg9qG1McjSxSOtj7HqFvscs+W4Q4lB0RbY/
	ahjKWv2fGlfD67oxKXY5yJR24XilI/bdtGG6cqh7O4Q7DseZnw5IWpdfUqGwPvRLLqnj
	b/cHygU6+Ld7Tids8e+NhxbIU1T/rKSdid8l2+YX5bsggYa4GtBCG/Bxx4o4nsR9dT8S
	kCby5RXHA8oBxWaRdDL/3tnyG6/E3nMockIMAS5FJN9Wbkr1BevIQYFCpHVb8NgoYwXV
	sfjqZzC+F5NT/xVsXdncSANTbyIGrYawVIXbGoeNyhjXdWRvF9lpEWo6G+1uDRpcXWko
	e2KQ==
X-Gm-Message-State: ALKqPwd+9ByMnC8YKlUtjm0yXPdRfOIrFbrPo3NoAYXC/vSppx449Ho1
	N4msabzXl0+jTQ2HRMFBnuPT6g==
X-Google-Smtp-Source: AB8JxZq26YIvBxe5d5HVAMvx+mjhfaXHYBrp45c1k53oVX/amBWu2rRNsimGoPmdgN5idj/6CSIPDw==
X-Received: by 2002:adf:dd03:: with SMTP id a3-v6mr12360100wrm.0.1526405004572;
	Tue, 15 May 2018 10:23:24 -0700 (PDT)
Received: from venice.bhome (94-38-2-55.adsl-ull.clienti.tiscali.it.
	[94.38.2.55]) by smtp.googlemail.com with ESMTPSA id
	44-v6sm849482wrv.47.2018.05.15.10.23.21 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 15 May 2018 10:23:21 -0700 (PDT)
Reply-To: kreijack@inwind.it
Subject: Re: [PATCH 7/8] Make more generic the code for raid6 rebuilding
To: grub-devel@gnu.org
References: <20180511192446.15942-1-kreijack@inwind.it>
	<20180511192446.15942-8-kreijack@inwind.it>
	<20180514185710.GH8760@router-fw-old.local.net-space.pl>
	<20180514190735.GJ8760@router-fw-old.local.net-space.pl>
From: Goffredo Baroncelli <kreijack@gmail.com>
Message-ID: <1e45dfad-263e-6096-818a-2121328e0b3a@gmail.com>
Date: Tue, 15 May 2018 19:23:19 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180514190735.GJ8760@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::242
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
X-List-Received-Date: Tue, 15 May 2018 17:23:34 -0000

On 05/14/2018 09:07 PM, Daniel Kiper wrote:
> On Mon, May 14, 2018 at 08:57:10PM +0200, Daniel Kiper wrote:
>> On Fri, May 11, 2018 at 09:24:45PM +0200, Goffredo Baroncelli wrote:
[...]
>>>  static grub_err_t
>>> -grub_raid6_recover (struct grub_diskfilter_segment *array, int disknr, int p,
>>> -                    char *buf, grub_disk_addr_t sector, grub_size_t size)
>>> +raid_recover_read_diskfilter_array (void *data, int disk_nr,
>>
>> s/raid_recover_read_diskfilter_array/raid6_read_node_gen/
> 
> s/raid_recover_read_diskfilter_array/raid6_recover_read_node_gen/

I am not sure about the "_gen" postfix. This is an handler for a specific case
(using the struct grub_diskfilter_segment).

> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

