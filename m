Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lKpMM-00075q-4o
	for mharc-grub-devel@gnu.org; Fri, 12 Mar 2021 16:30:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38796)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bruce.dubbs@gmail.com>)
 id 1lKpMH-00074O-9L
 for grub-devel@gnu.org; Fri, 12 Mar 2021 16:30:09 -0500
Received: from mail-oi1-x232.google.com ([2607:f8b0:4864:20::232]:34033)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bruce.dubbs@gmail.com>)
 id 1lKpMC-0002NM-UW
 for grub-devel@gnu.org; Fri, 12 Mar 2021 16:30:08 -0500
Received: by mail-oi1-x232.google.com with SMTP id x78so28320735oix.1
 for <grub-devel@gnu.org>; Fri, 12 Mar 2021 13:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=subject:to:references:from:message-id:date:user-agent:mime-version
 :in-reply-to:content-language:content-transfer-encoding;
 bh=oH027nF3dPt4k9VF9hZaMV8mUbY2tRYs2249MCP8qV0=;
 b=PlfWmM/NU6eAWM6clG6L/xAEWbN3R/CkfECtZ3cAXc9EzONa2gVvkiaDReFZZDBfsE
 xKakDUBf80Zq7A8+f/19VuktZq6lgW0fcShleiRSPLP6DndHeQkrZTUq76TQbPkBHbjv
 eMNUcY4YcvHGwtYCdQwGyzCDaVyTzhLNcH2G4tHfCWLWhY0BbvACijCuHKg2j573cwvd
 ymag+zxBWk+ggO2smL6jlp8cQacZ5T6EXGF8Ttxr6AFHeLNF87Sg9mpsIMMgyVNHm/Sg
 fOMnRH4cK6ciI9xhkV7ZhuE5uZ5c1Ld6X1Wc6JACESgbT8ii3lV+YD7m+g0lqGMTQnXx
 U5qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=oH027nF3dPt4k9VF9hZaMV8mUbY2tRYs2249MCP8qV0=;
 b=D4O63LfTACCy3Ar9lcqP5pXrZsYLkUsP1h3b9KaPbuxcPaXHkceXe3Cwy+PNtzsdIw
 387NnhK5OQNdlZHQRJAvzkOO/NT/nTqTcUDvpWJq8vaUaQRMCF8+yfe9f6YIFzcL2+b4
 QuJpkH7/c3HeYvhLFLW5/cgC0rqsgUF02EtU0irEmkVbw+RfLdbfqV3sxIKZazhyj86C
 8nUE2B5B6ptoE9EIIkMe49BweMQ7jwdtJhM8rovKBKRO073p4vzNUF97da6rLhQQV+cZ
 IKP0TwX0BowDr+gdRQ0YM1vvmaGwajVn7l/t7+7U2aM9dfg3YJfId+22AZyWDKYyQdnd
 eHVg==
X-Gm-Message-State: AOAM532qf+S4YpjaSyEkiU69bMcMrU7KGdux+RGfby/dwM5mTJAXMUV6
 UKle8CPZVUF6yi+iv+LYbWhOfih/ReE=
X-Google-Smtp-Source: ABdhPJxxuDQ56GVvhUbTTpVFB71n1KYPgev0EW/YwwdsTg/P+88rIOsfvUxJAOdWc3rH4EdWugmQIQ==
X-Received: by 2002:aca:4fc1:: with SMTP id d184mr11295107oib.31.1615584602917; 
 Fri, 12 Mar 2021 13:30:02 -0800 (PST)
Received: from [192.168.0.91] (cpe-70-94-157-206.satx.res.rr.com.
 [70.94.157.206])
 by smtp.gmail.com with ESMTPSA id g11sm2013574ots.34.2021.03.12.13.30.01
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 12 Mar 2021 13:30:02 -0800 (PST)
Subject: Re: GRUB 2.06~rc1 released
To: grub-devel@gnu.org
References: <20210312195745.42xh57cmbk5lxspd@tomti.i.net-space.pl>
From: Bruce Dubbs <bruce.dubbs@gmail.com>
Message-ID: <7784ab76-673e-23b4-80d7-6a8a9456bf8d@gmail.com>
Date: Fri, 12 Mar 2021 15:30:01 -0600
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <20210312195745.42xh57cmbk5lxspd@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::232;
 envelope-from=bruce.dubbs@gmail.com; helo=mail-oi1-x232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 12 Mar 2021 21:30:09 -0000

On 3/12/21 1:57 PM, Daniel Kiper wrote:
> Hi all,
> 
> The GRUB maintainers are proud to announce the GRUB 2.06~rc1 that has
> been just released.

Congratulations.

For LFS, we do a very simple build in a sparse environment.  Here are a 
few observations.

We use:

./configure --prefix=/usr          \
             --sbindir=/sbin        \
             --sysconfdir=/etc      \
             --disable-efiemu       \
             --disable-werror

That works cleanly.  However there are two files that generate warnings:

./grub-core/script/parser.y:92.1-12: warning: deprecated directive: 
‘%pure-parser’, use ‘%define api.pure’ [-Wdeprecated]
    92 | %pure-parser
       | ^~~~~~~~~~~~
       | %define api.pure

./grub-core/script/parser.y: warning: fix-its can be applied.  Rerun 
with option '--update'. [-Wother]

grub-core/lib/libgcrypt-grub/cipher/rijndael.c: In function ‘do_setkey’:
grub-core/lib/libgcrypt-grub/cipher/rijndael.c:229:9: warning: suggest 
braces around empty body in an ‘if’ statement [-Wempty-body]
   229 |         ;
       |         ^

grub-core/lib/libgcrypt-grub/cipher/rijndael.c:352:21: warning: 
comparison of integer expressions of different signedness: ‘int’ and 
‘unsigned int’ [-Wsign-compare]
   352 |       for (i = 0; i < keylen; i++)
       |                     ^

It seems that the above is run twice by make, but the fixes are trivial.

For make check, I get 43 failures.  Many appear to be due to our sparse 
environment.  In most cases I think these tests should be SKIP instead 
of FAIL, but I'll follow up with a more detailed report later.

   -- Bruce
      linuxfromscratch.org

