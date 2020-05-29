Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jeVKp-0005uq-Bk
	for mharc-grub-devel@gnu.org; Thu, 28 May 2020 23:05:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56034)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1jeVKn-0005sk-Dc
 for grub-devel@gnu.org; Thu, 28 May 2020 23:05:25 -0400
Received: from mail-pg1-x544.google.com ([2607:f8b0:4864:20::544]:42984)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1jeVKl-0007ko-P2
 for grub-devel@gnu.org; Thu, 28 May 2020 23:05:25 -0400
Received: by mail-pg1-x544.google.com with SMTP id 124so641023pgi.9
 for <grub-devel@gnu.org>; Thu, 28 May 2020 20:05:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:in-reply-to:references:date:message-id
 :mime-version; bh=1itjX/cM4wbDEOVkiC4pbgNdKqSbN3snbts2Rfl5SE8=;
 b=h8VJYO50Leq2M8VnCafT2YCnlAZkvjz55rBzBGZ4xv3QdOyWcv+5mN6bws1xNqkVL4
 pUFLGGFiyPlxGuF7r2oyMj2sBOIO0NBIs5/GZ3sgGBPRMmWxo9R10f2w0DEMwWw5D+sC
 KhthfNZcLt+eeYw155Cwx31O9DkQteyXqd578=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=1itjX/cM4wbDEOVkiC4pbgNdKqSbN3snbts2Rfl5SE8=;
 b=OygWuVqx4fPvfrxgxP7IclwOBqgIJTdhI//AS6KZA2xXMJ39LhEbZFu8KYzwGLmSrb
 bSGDw7E4AV3O/ZPzUapi2x+IFLK52rdIV1mKgSBPoJ3snltQVEs+ohyRBWODYWkXgGv4
 4ftlfwi4Q4KpBpMpguQCxThwXVjf7Fnlfdsgl3WV45KNr8zCTJY9VioGDoIWg9LyvKbO
 TqtpmUjoPuQwG0x8Wi/VuBDfmsUsckPoPJcP0JfVYvJbDSJ/k38t48glry8b0C3cqk4P
 gFOAkeT7U9kIfwhdla3oxr2mGf6xt8zefdLYm09obZcMNH0z9bIMXEOAAXz4WBWI+Ow2
 pdkg==
X-Gm-Message-State: AOAM531/7a+RLZxK/ZumRgK//1VW7z3t4EnZ5xW7eZqqn5Mp6YhUjhwF
 IpWx5xloimnX6hWzGyFMJqQFZg==
X-Google-Smtp-Source: ABdhPJxYM+8JdBXbJ4G/Rrniq1nb/nNmjmw9fpCcmNmoTzGqBO1xaeq7YcqhwUGkiV+6IQ+WOKRJbA==
X-Received: by 2002:a63:1617:: with SMTP id w23mr6312225pgl.248.1590721521684; 
 Thu, 28 May 2020 20:05:21 -0700 (PDT)
Received: from localhost
 (2001-44b8-111e-5c00-55e9-59ce-4be0-c805.static.ipv6.internode.on.net.
 [2001:44b8:111e:5c00:55e9:59ce:4be0:c805])
 by smtp.gmail.com with ESMTPSA id p190sm5969279pfp.207.2020.05.28.20.05.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 28 May 2020 20:05:20 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: Charles Duffy <charles@dyfis.net>
Cc: grub-devel@gnu.org, ignat@cloudflare.com
Subject: Re: Tools for testing Grub / Go OpenPGP compatibility
In-Reply-To: <CAEHm_siMgKVUiu3rYTj17m-k_0ML3xjwPAApPa8ptXajcLaUcA@mail.gmail.com>
References: <CAEHm_sjn_M8xkxPJyWkzAGP9qLZKS2_8s82i6GMNLctYTm5qpw@mail.gmail.com>
 <87d06o1xh4.fsf@dja-thinkpad.axtens.net>
 <CAEHm_siMgKVUiu3rYTj17m-k_0ML3xjwPAApPa8ptXajcLaUcA@mail.gmail.com>
Date: Fri, 29 May 2020 13:05:17 +1000
Message-ID: <878shb1lw2.fsf@dja-thinkpad.axtens.net>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2607:f8b0:4864:20::544;
 envelope-from=dja@axtens.net; helo=mail-pg1-x544.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Fri, 29 May 2020 03:05:25 -0000

Charles Duffy <charles@dyfis.net> writes:

> On Wed, May 27, 2020 at 11:42 PM Daniel Axtens <dja@axtens.net> wrote:
>
>> My team has been working on the verifier area to support appended
>> signatures (used to sign Linux kernel modules, and on at least powerpc64
>> also used to sign the kernel), so I have some familiarity with the
>> area. Where would I find the original patch?
>>
>
> Thank you!
>
> The most recent version I'm aware of is
> https://lists.gnu.org/archive/html/grub-devel/2016-11/msg00073.html,
> from November 18, 2016. An earlier version can also be found at
> https://lists.gnu.org/archive/html/grub-devel/2016-03/msg00298.html (March
> 30, 2016). The version the test suite uses for its "grub_202_patched" build
> is at
> https://github.com/charles-dyfis-net/grub-openpgp-compat-test/blob/master/pkgs/grub_2.02/openpgp-hashed-keyid-subpacket.patch,
> but since I did some repair to square it against the final grub 2.02
> release it's not Ignat's original work.

Thanks. I have used your one on github and rebased it onto master. It
was painful but not stupendously so, although my experience is doing a
lot of linux kernel backports so I have a very high bar.

I'm posting it to the list now. I will need to see a copy of your patch
with an appropriate Signed-off-by before I can add my Signed-off-by, per
the DCO rules, and I imagine it'll also be in need of some cleanup too.

Regards,
Daniel

> Any guidance you're willing to offer would be welcome -- I'm hoping to find
> a good chunk of time this weekend, but it's been ~20 years since I spent
> the bulk of my time in C, so there's been a bit of skillset atrophy; I'm
> trying to be slow and cautious. The next step I'm planning on taking is
> amending the test framework to automate attaching gdb to its test cases;
> with that done, I expect to be in a place to start walking through the
> existing code and making notes on how existing behavior squares with the
> RFC.

