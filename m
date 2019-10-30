Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iPrMt-0002tE-IV
	for mharc-grub-devel@gnu.org; Wed, 30 Oct 2019 13:02:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35559)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iPrMq-0002t8-SP
 for grub-devel@gnu.org; Wed, 30 Oct 2019 13:02:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iPrMo-0004HI-Rq
 for grub-devel@gnu.org; Wed, 30 Oct 2019 13:02:43 -0400
Received: from us-smtp-2.mimecast.com ([205.139.110.61]:40400
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iPrMo-0004BB-If
 for grub-devel@gnu.org; Wed, 30 Oct 2019 13:02:42 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1572454960;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=07TdEpevTRmwuZrr+fG0WyAGzIXnshMbfc2SRCFFe30=;
 b=HLddGQrgGcPJ2U63SIXfMV3H49kebTzQBGaca9PeJjO6fljFSIPk4shZbuZ1lfy84Pl39l
 dopePT+KRR8bh0C5FiLQtKZCelH8vbiV5PPQKD8rXPYTFYQ5tq9JCxePC9k7Fqlp/fNG3t
 Gq4s6XCjs0fMdQXdVCwLi+b9jx0yWCI=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-344-kKRar9hdPSK0Gm4A-mh7XA-1; Wed, 30 Oct 2019 13:02:38 -0400
Received: by mail-wm1-f71.google.com with SMTP id b10so1144519wmh.6
 for <grub-devel@gnu.org>; Wed, 30 Oct 2019 10:02:38 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=xjPTU13L1KRuI6sdopqMXwH2qKrnLYaijnIkaAcfLRI=;
 b=XgfwHiix7aeeflgO29EJtj/y6AuS9sBRvZ1Dh+JzC0uP3OW8fyvQCmu3jRUK8CmoVN
 fxXbNGLXjLwbmCRroWwEjktFABypg5k6Baoojah9rHIU9NSm8AVcCUSId+CggrAJalBF
 pSbOhwsLxuaA40bYnZNJfjFahTavXyqkDTk+OUww/gQBLJ1B8aqjZQn7kCExPyWXMsjc
 UzX+4zzBigPzhUSylhOurwe+B++Wq+yegxlUvDNEWDFM5OJ4NHECokcbG0Xh815SJdGN
 9EiVOamRjLXRKx4YJH573uX4yGinBj0WFZBtm+u1eZ2QZLrxMPdsVirVzZ5a6JtSR+6O
 zlmQ==
X-Gm-Message-State: APjAAAUK9x3jd7HOOrmgx4HeMNo7iobvlSfHFFYIh0comXkXhMpYSAtJ
 XJsXt7ZVNTkjg7OCjIjGD28pHUV+/XEFYLnOQ8UvUf6YHhJ1gG3g7Ak+ZZGzG5ky2ZdRmp+nYu9
 RxPytv7Qzl8o=
X-Received: by 2002:adf:fc41:: with SMTP id e1mr851527wrs.263.1572454957684;
 Wed, 30 Oct 2019 10:02:37 -0700 (PDT)
X-Google-Smtp-Source: APXvYqw78jP/KtASAWD1lY+NoIrNa8NhkRqGfGT/cECnOR4IndbcO2N5qQ9mpr+qitlP6yEAuGZtsg==
X-Received: by 2002:adf:fc41:: with SMTP id e1mr851502wrs.263.1572454957443;
 Wed, 30 Oct 2019 10:02:37 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id u1sm664454wrp.56.2019.10.30.10.02.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Oct 2019 10:02:36 -0700 (PDT)
Subject: Re: [PATCH v5 4/5] normal/main: Search for specific config files for
 netboot
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
References: <20191029141612.29488-1-javierm@redhat.com>
 <20191029141612.29488-5-javierm@redhat.com>
 <CAEaD8JOJXWuV+bBqK+ROjyKW3q-Hdc_nGHzDEfoEjs5=pRDUNw@mail.gmail.com>
 <8509c8d0-69f7-f207-e73b-47e666ebc7be@redhat.com>
 <CAEaD8JNcfawXb1esy+GKv0c-ueO_BaFuGyPPcGCh6EW_ukbi-g@mail.gmail.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <b445aaf2-8324-5b9f-11bf-36099aef716a@redhat.com>
Date: Wed, 30 Oct 2019 18:02:35 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.1.1
MIME-Version: 1.0
In-Reply-To: <CAEaD8JNcfawXb1esy+GKv0c-ueO_BaFuGyPPcGCh6EW_ukbi-g@mail.gmail.com>
Content-Language: en-US
X-MC-Unique: kKRar9hdPSK0Gm4A-mh7XA-1
X-Mimecast-Spam-Score: 0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 205.139.110.61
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
X-List-Received-Date: Wed, 30 Oct 2019 17:02:46 -0000

On 10/30/19 2:45 PM, Vladimir 'phcoder' Serbinenko wrote:
> We had a discussion with Daniel and agreed on following:
> 1) we accept the feature

Great, thanks.

> 2) we want to have an option to specify grub config file. And if this
> option is present, the scanning would be disabled

Sure, you mentioned that this should be a DHCP option. Which option were
you thinking that could be used for this?

> 3) to avoid multiple round-trips can we request all the possible files in
> parallel?
>=20

It this even possible with GRUB? I thought that didn't have multi-tasking
support so we couldn't parallelize the requests to the TFTP server.

Best regards,
--=20
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


