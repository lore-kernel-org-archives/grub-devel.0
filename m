Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nEnOj-0007O3-MG
	for mharc-grub-devel@gnu.org; Tue, 01 Feb 2022 02:16:18 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41918)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gmazyland@gmail.com>)
 id 1nEnOc-0007KC-PL
 for grub-devel@gnu.org; Tue, 01 Feb 2022 02:16:15 -0500
Received: from [2a00:1450:4864:20::52d] (port=43852
 helo=mail-ed1-x52d.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gmazyland@gmail.com>)
 id 1nEnOZ-0003pM-Pz
 for grub-devel@gnu.org; Tue, 01 Feb 2022 02:16:10 -0500
Received: by mail-ed1-x52d.google.com with SMTP id w14so32230957edd.10
 for <grub-devel@gnu.org>; Mon, 31 Jan 2022 23:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=message-id:date:mime-version:user-agent:subject:content-language:to
 :references:from:in-reply-to:content-transfer-encoding;
 bh=m7Qz41u+5SqE9f+0y6vtQkqw7t79bNu/Jr5AfwW/ZEk=;
 b=C+6kKzHBIwbNQZsovfqK2PfWKEfxVo9t0EKCnjXTQyPUOUsL0QjkZHmZ+N/xDTG+YG
 ZSm5e8DVvA5AAXQfNv3Kek2WRbempgTQuAudgaWiM/qSD0JOriJIPaQbhqIoHEst+qBu
 vyIy7skjb+FbCVlp1VhQVJFcLv750mcrCE7d6MPXFA+Erz3Qrsj0dORjWY9cJZXJKo+c
 6t6WxbxePUpyfJ3XQar01Hkqf4W+u4yr6Kl4xR38mVXuqvsoOjaLaAYKAqnA/q1GrHpm
 633CrnY+WDN810XMDBmsWkvARZ9L2sn/i0OytxQDNamF4U3ARMR+wYeGWid3lbELs0yi
 jWbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:references:from:in-reply-to
 :content-transfer-encoding;
 bh=m7Qz41u+5SqE9f+0y6vtQkqw7t79bNu/Jr5AfwW/ZEk=;
 b=Z8zVY2Mfls3m9SHnutikBf5Hq3/8ozk9KEWoYgHPMQYmwCeOzW80/yAhlEsjqaWu5t
 TfB80Ccz++sk1eJbi6VJLfzlqgonURpq8zILy5C47GyirYOdn14G9XCZUSx3Mt/18c/9
 PBEG4zhvNzN23EVYKzbK2U12uhv+oOZOxSKamm+3WAfkvp8Srh4Qds1J4I2vBzvI0HWg
 F0m0DW5CacXJ2gWXiSWcL4bZ17ACz5EVp+kE15bqFEhCjgPsWyi32PxjgvZevutDXvSd
 mpQlsmHtAGgTu5XLdzLEGYJok1OsywgnBVNfl3sSK/HCX47S9/KzWp3fmF3/FK+Bl+Sz
 7v1Q==
X-Gm-Message-State: AOAM532qG4H4M/ufd0XwuJPUSrw6mpDNNDriXlxO7W9hV6HPoZphOlmp
 QU18TDUGzB9LNgB+fie/7oom1AZNTws=
X-Google-Smtp-Source: ABdhPJxjyjNdpwHVklS0zNqB0/x2MxrihG9n5qrQ3cdZscnngiswbV51Sj4LwMm6DY2Mvb2jmtZLcw==
X-Received: by 2002:a05:6402:650:: with SMTP id
 u16mr23809636edx.167.1643699766111; 
 Mon, 31 Jan 2022 23:16:06 -0800 (PST)
Received: from [147.251.77.5] (dhcp-77-005.eduroam.muni.cz. [147.251.77.5])
 by smtp.gmail.com with ESMTPSA id w8sm14252781ejq.220.2022.01.31.23.16.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 31 Jan 2022 23:16:05 -0800 (PST)
Message-ID: <718497b4-8654-e9d4-436d-9fd444ad5b6b@gmail.com>
Date: Tue, 1 Feb 2022 08:16:04 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.1
Subject: Re: [PATCH 1/2] plainmount: Support decryption of devices encrypted
 in plain mode.
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>, Maxim Fomin <maxim@fomin.one>
References: <HQqG3ipTdbAzwGhGMlJBPk8bhJy2CKxTi6MiFYM4-xS1hePHFTDvgLvXswSRjhLmabVAN5ckbC4QZr4u1WwxsvKFxHJNoj7AnphPNDTztBI=@fomin.one>
 <73548fe6-5f26-3883-d069-33806b76bc0d@gmail.com>
 <DqBUvBZqJ_7NZFLV0TxBLkS9GL7czP_QvPZasuQCSEFriZQR7-2kzAhkCDlz-vuAXsYRd5-tb5g5gAunUramXqC9aJrwbNT8ulFh6SiIosQ=@fomin.one>
 <20220131204547.07e511ac@crass-HP-ZBook-15-G2>
From: Milan Broz <gmazyland@gmail.com>
In-Reply-To: <20220131204547.07e511ac@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::52d
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::52d;
 envelope-from=gmazyland@gmail.com; helo=mail-ed1-x52d.google.com
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-0.001, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 01 Feb 2022 07:16:15 -0000

On 01/02/2022 03:45, Glenn Washburn wrote:
> On Mon, 31 Jan 2022 17:40:24 +0000
> Maxim Fomin <maxim@fomin.one> wrote:
> 
>> ------- Original Message -------
>>
>> On Monday, January 31st, 2022 at 14:15, Milan Broz <gmazyland@gmail.com> wrote:
>>
>>> On 30/01/2022 20:40, Maxim Fomin wrote:
>>>
>>>> This patch introduces support for plain encryption mode (plain dm-crypt) via
>>>>
>>>> new module and command named 'plainmount'. The command allows to open devices
>>>>
>>>> encrypted in plain mode (without LUKS) with following syntax:
>>>>
>>>> +
>>>
>>> ...
>>>
>>>> +#define GRUB_PLAINMOUNT_UUID "00000000000000000000000000000000"
>>>>
>>>> +#define GRUB_PLAINMOUNT_CIPHER "aes-cbc-essiv:sha256"
>>>>
>>>> +#define GRUB_PLAINMOUNT_DIGEST "ripemd160"
>>>>
>>>> +#define GRUB_PLAINMOUNT_KEY_SIZE 256
>>>>
>>>> +#define GRUB_PLAINMOUNT_SECTOR_SIZE 512
>>>
>>> Sooner or later we will have to change this default in cryptsetup
>>>
>>> (as ripemd and CBC mode are no longer the best options) and you
>>>
>>> you will create data corruption here (as there is no way in plain
>>>
>>> mode to check that the mode is set correctly).
>>>
>>> Not sure if it is possible, but in normal system it should be required
>>>
>>> that these parameters are set in /etc/crypttab, grub should perhaps
>>>
>>> require explicit setting them in config too?
>>>
>>> Milan
>>
>> These default values can be fixed or removed altogether. Some additional points.
>>
>> 1. Just to clarify - mounting device in plain mode with wrong parameters (it is irrelevant
>> whether default values or explicitly set arguments are wrong) does not case data corruption
>> per se, data corruption requires writing to such device. And writing to unformatted device
>> is complicated by the fact that no command operating on files will work with such device.
>> User can corrupt data only if he uses some grub command which has functionality to write
>> arbitrary byte data to arbitrary device (like 'dd' command) at arbitrary device offset.
> 
> I agree. I don't think data corruption is a big issue because GRUB
> doesn't (generally) write to disks.

Yes, what I meant is in some situations like when the encryption use 4k sectors while
default here is 512Bytes. Then you can have the first 512B decrypted correctly
(the rest 7 512B sectors is garbage, as it fits in 4k larger sector - depends on IV setting).
This is enough to detect FS signature but obviously not correct data.
(In most real cases you get garbage in the whole sector.)

It is perhaps ok to ignore it, though.

...
  
> I'm fine with default arguments, _if_ the defaults are common (eg. if
> cryptsetup has defaults use those). As a user of plainmount, I think
> I'd want to always be explicit incase the defaults changed. Of course,
> not having defaults is okay too.

FYI: The defaults from patch are default for plain device in cryptsetup since
version 1.1.0 (2010).
But we have to change it soon, perhaps in 2.5 release.

Milan

