Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jH8M6-0004cH-Jx
	for mharc-grub-devel@gnu.org; Wed, 25 Mar 2020 11:54:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47093)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pgnet.dev@gmail.com>) id 1jH8M3-0004aM-NV
 for grub-devel@gnu.org; Wed, 25 Mar 2020 11:54:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pgnet.dev@gmail.com>) id 1jH8M2-0000oL-OO
 for grub-devel@gnu.org; Wed, 25 Mar 2020 11:54:07 -0400
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e]:42539)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <pgnet.dev@gmail.com>) id 1jH8M2-0000nz-Fe
 for grub-devel@gnu.org; Wed, 25 Mar 2020 11:54:06 -0400
Received: by mail-pf1-x42e.google.com with SMTP id 22so1221128pfa.9
 for <grub-devel@gnu.org>; Wed, 25 Mar 2020 08:54:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=reply-to:subject:to:cc:references:from:message-id:date:user-agent
 :mime-version:in-reply-to:content-language:content-transfer-encoding;
 bh=BwlbC+QZcxbnyPwwbuzd/Ozb9tm+6YAqdCnyW9PEcsI=;
 b=Sf+ZzrgTmd3EmxP5AHxQqt6BUi119FruoyOJOI7MAEy78zu1es3yP10fz+vOHQaNMA
 JEw9T1YWEtlLMjsEWPyE2LDh9e+YK/tD0Bm+T1qRMpjCrErGGQ1dplbSJd0BJrHXCJck
 qS7mHIo7S3xjoXJqZv6a3E5gBOi0SJxxYZ4qKlt4F7IN0H9n7JPeBiTwKHMWc7sRfAJH
 H0X4q/Pvr2B4s0m01OnjHgFJNBjCgzeZ2C7i/l7YQ1LifHcntbHBtCDOIJUMywlWjskr
 DZXp5u/IQrFgB684QfoF/2AUejIDwafxGlfPDCfcjcwZn5oVySuSbW1j4WP2iOo/pYYN
 +ynw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:reply-to:subject:to:cc:references:from
 :message-id:date:user-agent:mime-version:in-reply-to
 :content-language:content-transfer-encoding;
 bh=BwlbC+QZcxbnyPwwbuzd/Ozb9tm+6YAqdCnyW9PEcsI=;
 b=e4WdjOBC1li4IqgJNoiVe5Ie5AXFxguw/fMGtA0nDwW0jcwnxLfSVpL1tZbZyWi4rB
 14RGj7rc2395vsjXNBTtkm151DxsFvlEbWB9z+VCkrgc7V7qXnfiPYqi/dWvtA3l7I+6
 egizQbC3u44RHi3/7pdYAKmM83XvAkTMZjs8JqlPyod2fFulNf5ovwLi4Ec9eOZCzvFw
 ZQN5qmX/0wF5WaCwsyVlixVfqKzIGFMFnYRSw+Fet1Q91pf6o3vMSjgGShgCG5vG3qvP
 7q36/r2Z+8uAZp8q98nN7qty3Fd0IIc6WfL7IwibA0a2YonT5DvM56uMKuoegRXQT37W
 EH7A==
X-Gm-Message-State: ANhLgQ1DOmFaDnwP03yx+VuM6RZ6ZG10Q0avv2ew3y4zg1WWKmcAgV9q
 NHDUvQtAqXTc98xoA6s46cY=
X-Google-Smtp-Source: ADFU+vsHY8/d9VJ+2/Hg9ifeaGZUiTHAOys1sV58MXZyMJdrdT/Cf7a05yHXDtBDj3JMwyOEr7Fgog==
X-Received: by 2002:a63:ec42:: with SMTP id r2mr3841049pgj.386.1585151645170; 
 Wed, 25 Mar 2020 08:54:05 -0700 (PDT)
Received: from mua.localhost (99-7-172-215.lightspeed.snmtca.sbcglobal.net.
 [99.7.172.215])
 by smtp.gmail.com with ESMTPSA id q103sm4713312pjc.1.2020.03.25.08.54.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 25 Mar 2020 08:54:04 -0700 (PDT)
Reply-To: pgnet.dev@gmail.com
Subject: Re: disk/mdraid1x_linux.c:181:15: warning: array subscript ...
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Michael Chang <mchang@suse.com>
References: <c9220057-3f5d-ae09-6c86-7d5c17356e86@gmail.com>
 <9634719282783168194@scdbackup.webframe.org> <20200325072728.GA13446@mercury>
 <4529f884-f8d0-1cf5-0331-0c76d1b5e4bc@gmail.com>
 <9096c367-0d2a-c8e1-f662-741508ef8d86@molgen.mpg.de>
From: PGNet Dev <pgnet.dev@gmail.com>
Message-ID: <31d3cbb4-30c4-975b-6f60-3bb67ef70496@gmail.com>
Date: Wed, 25 Mar 2020 08:54:03 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <9096c367-0d2a-c8e1-f662-741508ef8d86@molgen.mpg.de>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::42e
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
X-List-Received-Date: Wed, 25 Mar 2020 15:54:08 -0000

On 3/25/20 8:52 AM, Paul Menzel wrote:
> Thanks, but please follow the mailing list netiquette

I was responding to a question asked by a developer in THIS thread

