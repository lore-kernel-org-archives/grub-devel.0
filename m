Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jFIZx-0005n9-Em
	for mharc-grub-devel@gnu.org; Fri, 20 Mar 2020 10:24:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48670)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pgnet.dev@gmail.com>) id 1jFIZv-0005n3-Fe
 for grub-devel@gnu.org; Fri, 20 Mar 2020 10:24:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pgnet.dev@gmail.com>) id 1jFIZu-0002b7-AF
 for grub-devel@gnu.org; Fri, 20 Mar 2020 10:24:51 -0400
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029]:53219)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <pgnet.dev@gmail.com>) id 1jFIZu-0002av-3s
 for grub-devel@gnu.org; Fri, 20 Mar 2020 10:24:50 -0400
Received: by mail-pj1-x1029.google.com with SMTP id ng8so2536301pjb.2
 for <grub-devel@gnu.org>; Fri, 20 Mar 2020 07:24:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=reply-to:subject:from:to:references:message-id:date:user-agent
 :mime-version:in-reply-to:content-language:content-transfer-encoding;
 bh=KmdJeVsV6vzyO7oH2SJ+CtLJLA1K0DU4hF2rfmqigWg=;
 b=PfcoMOvfTUBCTiWu1O8USe4L7jmyxvGFWZvt80DufhcOPnh41H7ZpGtnBD4Tt4MLct
 1EiLWMxVVhOt7r0P2AE8iyAU0+Xp4y0penOHn3zypyptH7Bst7RqEBN4KlKrY5fbd2z2
 w8H+Q4Lv9YAe/oYJO2ceiv82OjlU50gKatzPXtMKo9nyyYDa3PHrGX8Mu2tWYBN7yO8g
 Nol4sPPbXyrxC62ifm0OQAHgFhr2djECEPmVfV9KoqmDD67jl+3ZHQP5kS8J7HEbVUTC
 Bu9LGFfyby7t+qXyOiekGqIWAx+018TLmJ0oKMtb4tuyLaiK/KEszMF8MRMAnnB0NKh5
 By/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:reply-to:subject:from:to:references:message-id
 :date:user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=KmdJeVsV6vzyO7oH2SJ+CtLJLA1K0DU4hF2rfmqigWg=;
 b=KRLlI2x6CnVn7xq4yFSuY8CLKXiAquc9iwfxBq21lHSYp8dtzvmluf6Xh+ulkq4oY7
 ognNF6PPfBastknhSHL5QfTOAraEYLe6rUGyisFyZYvSs4QJ0wq8S/WSdGl+UQH12UUG
 Ut8D1dEepMsimtHa0D8HGUOmIs0iGk+vH9qA8XkPaVuLEnNzFDt7nguCDIQFqJlWkzrD
 6mNNTTtVqnriBvxq/5MoTd0AjSsWr+b6bF/eWhEZxUJ8K0f7jMWUXpX/yUl9b7ZNR6Nv
 cbCxz96PvxXgZv5Q6ZlQD49RaAIYNDfPtVWXVEI7116BmylWZXEERrxPNP1gmBQs1Sdp
 ZmDA==
X-Gm-Message-State: ANhLgQ3ukVl1DijD5wpnA06oIc3fb7JWRGBCQAuSTn9CBRSY+rDgx093
 FXQRHmlJ2goW/6HkBi4twAg=
X-Google-Smtp-Source: ADFU+vvTTzQM5otx/4cYBqrDmsQlXhRWhmpwCyn5KNQL3/0B7Ig39ztIhSLwPxEk2YjapT4eR6M7CQ==
X-Received: by 2002:a17:902:8f91:: with SMTP id
 z17mr8945846plo.234.1584714288968; 
 Fri, 20 Mar 2020 07:24:48 -0700 (PDT)
Received: from mua.localhost (99-7-172-215.lightspeed.snmtca.sbcglobal.net.
 [99.7.172.215])
 by smtp.gmail.com with ESMTPSA id z125sm5967514pfz.187.2020.03.20.07.24.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 20 Mar 2020 07:24:48 -0700 (PDT)
Reply-To: pgnet.dev@gmail.com
Subject: Re: are posix-shell-compliant continuation lines valid/supported, or
 not, in /etc/default/grub ?
From: PGNet Dev <pgnet.dev@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Eli Schwartz <eschwartz@archlinux.org>, xnox@ubuntu.com
References: <e79db980-de26-ddba-0807-f0f9d5b0864a@gmail.com>
 <CANBHLUjgZ90OauaNs+uZS8Ck2kC20SSqjiZR1=xU=tLxZOAMZQ@mail.gmail.com>
 <045c36fa-2574-e2af-00c4-5b77ef59363f@gmail.com>
 <CANBHLUit5LmbiCq9ymX9BS-9ZvcgcPTuFV2br9pqEeBzGVqAFw@mail.gmail.com>
 <39432393-ddb4-cd59-947d-bb4f37abd6ab@archlinux.org>
 <d3e4d8d7-125f-53d1-b969-bffe8ed5f085@gmail.com>
Message-ID: <c6db4536-74cf-2caa-87f8-d5cb3b7fa779@gmail.com>
Date: Fri, 20 Mar 2020 07:24:47 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <d3e4d8d7-125f-53d1-b969-bffe8ed5f085@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::1029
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
X-List-Received-Date: Fri, 20 Mar 2020 14:24:52 -0000

On 3/19/20 8:17 PM, PGNet Dev wrote:
> On 3/19/20 8:04 PM, Eli Schwartz wrote:
>> On 3/19/20 10:02 PM, Dimitri John Ledkov wrote:
>>> I hope you do understand that it
>>> is intended for all of the Ubuntu installer & upgrade integrations to keep
>>> valid configs compatible.

For anyone similarly interested, it looks like Ubu 18 *LTS* will NOT be getting a fast fix for 'this' Posix support for a bit, if at all, as it remains a ... "highly unusual configuration".

  https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1868138/comments/8

    "So given that 8.13 is affected - which was released a year ago, and it's a highly unusual configuration, this is not in need of an urgent hotfix."

::facepalm::



Eli, your admonition to consider a more 'stable' option moves to the front of the line.  Migrations to Grub + Arch & OpenSUSE spinning up today.

Thx for the comments folks.

