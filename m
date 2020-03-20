Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jF8A4-0001IN-Q3
	for mharc-grub-devel@gnu.org; Thu, 19 Mar 2020 23:17:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49506)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pgnet.dev@gmail.com>) id 1jF8A1-0001FE-Nr
 for grub-devel@gnu.org; Thu, 19 Mar 2020 23:17:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pgnet.dev@gmail.com>) id 1jF8A0-00088m-Hr
 for grub-devel@gnu.org; Thu, 19 Mar 2020 23:17:25 -0400
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f]:39975)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <pgnet.dev@gmail.com>) id 1jF8A0-00088L-9P
 for grub-devel@gnu.org; Thu, 19 Mar 2020 23:17:24 -0400
Received: by mail-pl1-x62f.google.com with SMTP id h11so1917364plk.7
 for <grub-devel@gnu.org>; Thu, 19 Mar 2020 20:17:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=reply-to:subject:to:references:from:message-id:date:user-agent
 :mime-version:in-reply-to:content-language:content-transfer-encoding;
 bh=5NGgm1x5MIKVOkF7ggxl9sbqp3JXD+w+A3f9LkrPYpw=;
 b=DH4R0GzUR5syu6JX24nyNobPbsOCHg294DoXfcjba1jwOuZ/Hj02gXUwuNHP61trE5
 sb7CqwvoZJelNzd+0PWhFD8LQB398UFld+v2TGdo6qKo6vG8/6K3+5+eMhHT7W+OD13n
 1SG3DbheWHHgkY7eSPYpd5NGD447ihhhYvusQ8V9cUoYeO4kR1sy4yqNxdqsoW/NYfRD
 wct6/yv3A4cUEe1bDJ1mSvesXAGfkGhJw73ESpcjRBjHBu4O7DLWyJ6KiQVJytxN1h1i
 xvVkYfDJuzJAvXl5uSQg1Z9q5//eI1lBXLA9RAAx9QPvpJ5tUH5PVMy+kdCByf5u00xn
 6D/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:reply-to:subject:to:references:from:message-id
 :date:user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=5NGgm1x5MIKVOkF7ggxl9sbqp3JXD+w+A3f9LkrPYpw=;
 b=uAfe/cIh0e8LLRhZ09CCQI0m3I/EmWjGc2BvsY2qV8MoK9j3pLEkrIu/EZI47tyive
 KXmlSLkew9Ds/RAfmxcEhZCko0N7sPS91Qi0OB7m1SHE7WEZRvmNbttVb+7FQx1nJ4rw
 iTUzFUdvzr7Gus3guPyRaahFVuj8zNEwXYtQKv8Q/fIpQ1ma8DkLsEgB4LeUbb+GHgPC
 5LVxcIyiT3F8mN8OVkE01c8ceNtFL73EnLpKkVRbM+LitLSSJfuGdziPkZvM5EJDk6mn
 17OH3vJr+3mxuY8cYvH8Gw5oHs+mj06Ec95ftOjDsW8n5lwTZGjT7vPL84vUINVf+JsW
 fRNw==
X-Gm-Message-State: ANhLgQ29W4wAUdeLV2m5AD2FmMwl+TdYFjhqw023eETNeR7H9IDIElXc
 yeHff2+QNFK+oWz4C7RBZio=
X-Google-Smtp-Source: ADFU+vvouJx01Bddqh5473n5WJLpxbkTR4wrJGSAqGHX9AXJDe3pXZLwA/QUR/lQt+kNWWlgdQm2vw==
X-Received: by 2002:a17:902:d712:: with SMTP id
 w18mr6823947ply.238.1584674242286; 
 Thu, 19 Mar 2020 20:17:22 -0700 (PDT)
Received: from mua.localhost (99-7-172-215.lightspeed.snmtca.sbcglobal.net.
 [99.7.172.215])
 by smtp.gmail.com with ESMTPSA id 17sm3684860pfu.166.2020.03.19.20.17.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 19 Mar 2020 20:17:21 -0700 (PDT)
Reply-To: pgnet.dev@gmail.com
Subject: Re: are posix-shell-compliant continuation lines valid/supported, or
 not, in /etc/default/grub ?
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Eli Schwartz <eschwartz@archlinux.org>, xnox@ubuntu.com
References: <e79db980-de26-ddba-0807-f0f9d5b0864a@gmail.com>
 <CANBHLUjgZ90OauaNs+uZS8Ck2kC20SSqjiZR1=xU=tLxZOAMZQ@mail.gmail.com>
 <045c36fa-2574-e2af-00c4-5b77ef59363f@gmail.com>
 <CANBHLUit5LmbiCq9ymX9BS-9ZvcgcPTuFV2br9pqEeBzGVqAFw@mail.gmail.com>
 <39432393-ddb4-cd59-947d-bb4f37abd6ab@archlinux.org>
From: PGNet Dev <pgnet.dev@gmail.com>
Message-ID: <d3e4d8d7-125f-53d1-b969-bffe8ed5f085@gmail.com>
Date: Thu, 19 Mar 2020 20:17:20 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <39432393-ddb4-cd59-947d-bb4f37abd6ab@archlinux.org>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::62f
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
X-List-Received-Date: Fri, 20 Mar 2020 03:17:27 -0000

On 3/19/20 8:04 PM, Eli Schwartz wrote:
> On 3/19/20 10:02 PM, Dimitri John Ledkov wrote:
>> I am sorry which email are the "quoted" phrases from?

not from an email.

directly from the bug I referenced, prior to coming here:

  https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1868138/comments/4


, subsequent to chats in #irc

>> Because that's nothing that I have said.

sure. that's clear, and certainly not assumed!

>> I hope you do understand that it
>> is intended for all of the Ubuntu installer & upgrade integrations to keep
>> valid configs compatible.

That's the assumption -- or at least the hope -- for all the mainstream distros.

And Grub's certainly about as consistent/portable/reliable/cross-everything as it gets.  And appears to include aforementioned Posix script compliance for the config script.

Ubu dev's proclaimation as otherwise is what caused the ... surprise ... & the questions here.

Bottom line ... Grub continues to work exactly reliably/predictably, as it should.

Ubu's install should be fixed, not hand-waved away for specious reasons.

That can be dealt with best in the bug itself.

thx.

