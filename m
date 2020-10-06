Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kPwmk-00075I-9v
	for mharc-grub-devel@gnu.org; Tue, 06 Oct 2020 19:54:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37134)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1kPwmi-000753-Hy
 for grub-devel@gnu.org; Tue, 06 Oct 2020 19:54:20 -0400
Received: from mail-pl1-x642.google.com ([2607:f8b0:4864:20::642]:43177)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1kPwmg-0001bY-Or
 for grub-devel@gnu.org; Tue, 06 Oct 2020 19:54:20 -0400
Received: by mail-pl1-x642.google.com with SMTP id o9so71274plx.10
 for <grub-devel@gnu.org>; Tue, 06 Oct 2020 16:54:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:in-reply-to:references:date:message-id
 :mime-version; bh=UE8dXyD8QnIfX9aLkQy2iPCkdcCLWxZw+pin5m+A7WY=;
 b=N9F2cFzAXbC7GNDZN3Hp/+l1LENu+aLhtVGlsF/wx0+maoU2+gVEhHJRbcLu1pxxzK
 W5hKe6rGI0Z41428JWrMNdYzApRIENhauFtQ8ZtObNaMU0CNnuKy0S9OP5Nk3n0JVJvQ
 Ghtxcq0WK5gsI3r2H6j+AgRFVN5+P5T7y7aDw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=UE8dXyD8QnIfX9aLkQy2iPCkdcCLWxZw+pin5m+A7WY=;
 b=g7DB8WfsZSnHV/eLa8dGnlNYbgQtU4zY5GGd2f4C/2StTm/GnM0GEmcr0UI+D6JK/W
 E5wlb/nhsccAhNzo+K8UuRZPbqPHndJTartj5EjITzDo6pSg1lOs71yQnt2KcHCxobyX
 Gpe0XgfIVAdWjcMuJFwF/42ZzFHwG1y2av2/WrxcXCvsXZ41N7komLjFKpPb6LEqAkFC
 uM+1p87N8bBZV4D4vQumv5mKqHwFTM5q83+9sKrpO0sWfX+eGLncainuC9XRuRH4jrjI
 dIUtlQpU+HZE1y7n6gYNq0Z9xwLyeB8Li+1mrC0/xu2ti/f3ap15V0Lst3fi3+9X8uqR
 7ujw==
X-Gm-Message-State: AOAM531tJyfKihzHcBxzWtebvnRATt1UR4ERN8xWj8kGGx90j3KTFsW2
 Sgfqmck8GMiQP7oAd7ntlR5NQQ==
X-Google-Smtp-Source: ABdhPJyBSH3E/h2hHKTD7dgvCD6EMi1l2ZJiZ6RlsZsrEjx47WSbclvuIBQq6YH4ByRdd8rRUoHh/A==
X-Received: by 2002:a17:90a:6984:: with SMTP id
 s4mr505921pjj.206.1602028456693; 
 Tue, 06 Oct 2020 16:54:16 -0700 (PDT)
Received: from localhost
 (2001-44b8-111e-5c00-2c7c-4262-00f0-7b26.static.ipv6.internode.on.net.
 [2001:44b8:111e:5c00:2c7c:4262:f0:7b26])
 by smtp.gmail.com with ESMTPSA id m12sm123720pjs.34.2020.10.06.16.54.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 06 Oct 2020 16:54:16 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: rashmica.g@gmail.com, alastair@d-silva.org
Subject: Re: [PATCH 08/18] libtasn1: import libtasn1-4.16.0
In-Reply-To: <20201002175858.GA14414@char.us.oracle.com>
References: <20201002051321.1538488-1-dja@axtens.net>
 <20201002051321.1538488-9-dja@axtens.net>
 <20201002175858.GA14414@char.us.oracle.com>
Date: Wed, 07 Oct 2020 10:54:13 +1100
Message-ID: <87pn5ux656.fsf@dja-thinkpad.axtens.net>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2607:f8b0:4864:20::642;
 envelope-from=dja@axtens.net; helo=mail-pl1-x642.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 06 Oct 2020 23:54:20 -0000

Hi Konrad,

>> +LICENSING
>> +=========
>> +
>> +The libtasn1 library is released under the GNU Lesser General Public
>> +License (LGPL) version 2.1 or later; see [COPYING.LESSER](doc/COPYING.LESSER)
>> +for the license terms.
>> +
>> +The GNU LGPL applies to the main libtasn1 library, while the
>> +included applications library are under the GNU GPL version 3.
>> +The libtasn1 library is located in the lib directory, while the applications
>> +in src/.
>
> GRUB is GPL-v3. This is not.
>
> Can you re-license it to be GPL-v3?

I believe we can combine and ship these together: any distribution of
grub that is compliant with GPLv3+ will also be compliant with
LGPLv2.1+. I source this from:

https://www.gnu.org/licenses/license-list.en.html#GPLCompatibleLicenses
https://www.gnu.org/licenses/gpl-faq.html#AllCompatibility

Or are you suggesting that we should additionally re-license the files
we import from LGPL to GPL per section 3 of LGPL2.1?

|   3. You may opt to apply the terms of the ordinary GNU General Public
| License instead of this License to a given copy of the Library.  To do
| this, you must alter all the notices that refer to this License, so
| that they refer to the ordinary GNU General Public License, version 2,
| instead of to this License.  (If a newer version than version 2 of the
| ordinary GNU General Public License has appeared, then you can specify
| that version instead if you wish.)  Do not make any other change in
| these notices.

I don't have strong feelings either way.

We already include MIT-licensed "jsmn" code our GPLv3 json module, so it
wouldn't be a change from our usual practice to include GPLv3-compatible
code by wrapping it in a module that claims GPLv3.

Kind regards,
Daniel

