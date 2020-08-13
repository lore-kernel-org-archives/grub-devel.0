Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k6DjZ-0004L9-EA
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2020 09:57:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41672)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jam_roma@yahoo.com>)
 id 1k6DjW-0004JT-Qm
 for grub-devel@gnu.org; Thu, 13 Aug 2020 09:57:30 -0400
Received: from sonic303-51.consmr.mail.gq1.yahoo.com ([98.137.64.233]:45929)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jam_roma@yahoo.com>)
 id 1k6DjT-0006eC-7Z
 for grub-devel@gnu.org; Thu, 13 Aug 2020 09:57:30 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1597327044; bh=QzzLJtKZu8u29SzgtXJRxTAMFNesTL0EMQ2CaeIcuXw=;
 h=Date:From:Reply-To:To:Subject:References:From:Subject;
 b=Qck/MBK1zXtTSQ3Xo0/JnKkOw6igi5d2kPgXoG5mkBezmlcVprXf33jEGNP1ZYwBtjg+FArgc0vcNxPgDC+9NvhRfYqqK5bAoPQMZqubrrlpxI+eAb6FTduFa2upXedqnUoyBH9+QsoRqbbvy7EfmpfmEzReY3RhYiq+YN+mOU/mb+9c0OnkkO0NV74HqFlzdEKp734lUcTghxwIrPwQphb00EWUgKbevMxtPGxjJS/VXFoByjv4sX3PgN/Soe6+aIT5JHZaJvDnQeFl69bf7LtvX31avvcJYmtqLM1oNgfB9lksP9yrkIlgE/Dk6xGOpOQ3sD58VeqXicoc/RhZoA==
X-YMail-OSG: 18Oju2kVM1kBJU1oJgfO62mQ7Z174mhbB8tgcINGJuS0uyNOUujh3bSZi8hiwTl
 4d37moTbbdP9VYDt4cSCKVEhzXMk4E1LBA2ortR3Qx2hbA015elW7uSDEe2_CHOyKnCjShkKSJOx
 Bu1a9JcVvsga3fAVif7QhunAUUGQ_aBXZvTcLn81K6.OO1as0uGDGWHinJq_Dpm_jdFADBTTLKUG
 stMng6_YlNcTdHXst6FqEvnC_N6fQMegenxHue4sb554z7mdmYMUDOei4o0OD0RgY08DoocCBEyV
 IPKDev8Wytz4eakLCqj9pehgG4Bt.IofJvTZK73Ia9B6T1tWUwSrDP9ZIITdTDxmlcYqHegpObFF
 P02JsKfGQHFpaMyw_3pq6hZL6qWjMlK95myUZMJ0pw1g0drEefXMlaRK1s0qj90Zxd_fuD.kVLZb
 9sGum6VbjLerviO2tOIO2ovH0dZcMl3GE6cS17ESXzdF7w0hmD8YadCFB2KQR8Ng3BSXsRWU9lH4
 abeLp9GaOH9AwpywNAtE4z5n9DPXyo9VXIpeFj6ZVQOYUTFHWSDYcnex3P83e_3ZgsoT9KEMEE6b
 1DUoQwmlSWLeTo6hvMPoJEMpT_JIZFXQUdrmsGnKntjI8r0baoGdFdA506CyeRqEb9hLV1Ps4isz
 2URg2nuaeVAnI6YIsDBg1h4TVryTeBp5hn30O.rPJBHVm8KOymqgLCd_57T4t1rD1zd5ZkmFwRCo
 RbXr51.6RoiAqIPiESaPElGMrdMl_Mje19yOFr_vzdKaybDUmB7.0rC8uW88fuAKkphvttSMEwQU
 9RMS.ahJ9lPdOgvzNQu2lXfTpMbSuD9UCqp5N7d.38hM4GJspiS6_jfEWKA.vFLf.Q8Dz8ds9OUb
 ByJEzQiPnma4ytZICG6.knKaS_crEqbDiGzgfgcZ6jvSa0vIeFlPHscs6iT.HTo1qelYxOC1rc3b
 exaqUpxwyqJPIPh_mUblHpMLQoi9UN5ACIVzc5fI_iEgH3RpQqN75Ps79xZde6PRmPsmth4B0kAJ
 l1UIjtpB4u1Xp1N2ZefDoqFr.EZwolJnuzJl9Et.uIlMnUw8BBOHS_V89970RauN2CQglvIkYTaC
 CWui0SJdmQ7xvbuIoVwJJV5zyCAGACR09syaWM0ihzpMgjw8DEy37AU1cOG6wDu1Iolbc7v7CVHl
 BVClH_8k2ah6HOW94v.gDzPhY7lV6hmrRXszs.hLuiXz9SY2XVbuvL5q83Y7iL9QP3UNOfLGWE8q
 mlee_j_SsgI6.z4O3SBEQSnp7_F2yxJyXLbR7J1fYvZyz9CNraC7ZP5PAwpK9_I4dvoSOgjYsQi9
 ONoRrUQg1WqSbmu0bQTdCFSFf9VIMMJYe1LqlFUQpZepdMhAam8qw5U_gmujk8QmYaizrhSqwNYC
 h.0wZwQ3hgQP8540icOyrp0B0.mErvhk_AK6g6_sXbFc-
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic303.consmr.mail.gq1.yahoo.com with HTTP; Thu, 13 Aug 2020 13:57:24 +0000
Date: Thu, 13 Aug 2020 13:55:22 +0000 (UTC)
From: Roma Jam <jam_roma@yahoo.com>
Reply-To: jam_roma@yahoo.com
To: grub-devel@gnu.org
Message-ID: <685823670.1163715.1597326922721@mail.yahoo.com>
Subject: grub2 + xhci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
References: <685823670.1163715.1597326922721.ref@mail.yahoo.com>
X-Mailer: WebService/1.1.16455 YMailNodin Mozilla/5.0 (Windows NT 6.3; Win64;
 x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/84.0.4147.105
 Safari/537.36
Received-SPF: pass client-ip=98.137.64.233; envelope-from=jam_roma@yahoo.com;
 helo=sonic303-51.consmr.mail.gq1.yahoo.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/13 09:57:24
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Spam_score_int: -1
X-Spam_score: -0.2
X-Spam_bar: /
X-Spam_report: (-0.2 / 5.0 requ) BAYES_20=-0.001, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-List-Received-Date: Thu, 13 Aug 2020 13:57:31 -0000

Dear Grub-devel Subscribers,

Hi everyone. 
Does anybody work on grub2 xhci implementation at the moment?

To speak briefly, we have an idea to use native drivers but we ran into the problem that native drivers does not work properly on hosts with xhci.

I wonder is there any chance to connect with someone who are developing or have developed xhci driver for now?
Or maybe to get the repositiory url?
Any information would be usefull.

Anyway, any sugestions are welcome and please feel free to reply me via this emal.

Sincerely,
Roman.

