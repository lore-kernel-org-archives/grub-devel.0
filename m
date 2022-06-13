Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o0kcI-0006sr-Fb
	for mharc-grub-devel@gnu.org; Mon, 13 Jun 2022 10:00:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39206)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <compudj@efficios.com>)
 id 1o0kcB-0006ol-Eo
 for grub-devel@gnu.org; Mon, 13 Jun 2022 10:00:28 -0400
Received: from mail.efficios.com ([167.114.26.124]:59922)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <compudj@efficios.com>)
 id 1o0kc7-00029D-EQ
 for grub-devel@gnu.org; Mon, 13 Jun 2022 10:00:21 -0400
Received: from localhost (localhost [127.0.0.1])
 by mail.efficios.com (Postfix) with ESMTP id 2294D3B10F9;
 Mon, 13 Jun 2022 10:00:09 -0400 (EDT)
Received: from mail.efficios.com ([127.0.0.1])
 by localhost (mail03.efficios.com [127.0.0.1]) (amavisd-new, port 10032)
 with ESMTP id ytcVYjVUi3F7; Mon, 13 Jun 2022 10:00:08 -0400 (EDT)
Received: from localhost (localhost [127.0.0.1])
 by mail.efficios.com (Postfix) with ESMTP id A9A433B14C9;
 Mon, 13 Jun 2022 10:00:08 -0400 (EDT)
DKIM-Filter: OpenDKIM Filter v2.10.3 mail.efficios.com A9A433B14C9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=default; t=1655128808;
 bh=aI6PzN9lXEK0hyp7LFwjblv4fYLLDcdjYxhB2mBqp04=;
 h=Date:From:To:Message-ID:MIME-Version;
 b=aJiCF2Uv3uZEv1JU2BVCDp13gUIK53UOQMO/BzZPA+SXuc8t7rkLC0cWZmvwVS34k
 6MnkVmOLorQ6PrhgZc4uNSgpI6WhtjNoz1knb937yy66w0RI/neSKOkv7iYx4ZOto0
 P1vgVsR0ADWiZywAbcOfVCFJhN55vbD+6aHyBDQE72tj4cEHU5RsAahfoEiyUUUOz2
 5KSZTYQYE+laVVovV/72SDsEvFRsTRAzfmh5yzOZcOmPzMJJYO+xO90mLwIR9ZxIHq
 X2XZIAH7x/0RF2VTVo9PXQmKz0VBqlOrvDZVTpzdByTiF1gk1XtJK9H5+SHFNs+Fpg
 t/qt5DZMA94sg==
X-Virus-Scanned: amavisd-new at efficios.com
Received: from mail.efficios.com ([127.0.0.1])
 by localhost (mail03.efficios.com [127.0.0.1]) (amavisd-new, port 10026)
 with ESMTP id yoCRG8Enc8Nh; Mon, 13 Jun 2022 10:00:08 -0400 (EDT)
Received: from mail03.efficios.com (mail03.efficios.com [167.114.26.124])
 by mail.efficios.com (Postfix) with ESMTP id 9CA723B155A;
 Mon, 13 Jun 2022 10:00:08 -0400 (EDT)
Date: Mon, 13 Jun 2022 10:00:08 -0400 (EDT)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: Jason Andryuk <jandryuk@gmail.com>
Cc: grub-devel <grub-devel@gnu.org>, Daniel Kiper <dkiper@net-space.pl>, 
 xen-devel <xen-devel@lists.xenproject.org>
Message-ID: <1164797797.55925.1655128808531.JavaMail.zimbra@efficios.com>
In-Reply-To: <CAKf6xpv3aBrzB=ds5jSd2MbFr=VePOMfJygos6E4cLegaizU0w@mail.gmail.com>
References: <20220609185024.447922-1-mathieu.desnoyers@efficios.com>
 <20220609185024.447922-3-mathieu.desnoyers@efficios.com>
 <CAKf6xpv3aBrzB=ds5jSd2MbFr=VePOMfJygos6E4cLegaizU0w@mail.gmail.com>
Subject: Re: [PATCH v5 2/5] grub-mkconfig linux_xen: Fix quadratic algorithm
 for sorting menu items
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Originating-IP: [167.114.26.124]
X-Mailer: Zimbra 8.8.15_GA_4272 (ZimbraWebClient - FF100
 (Linux)/8.8.15_GA_4257)
Thread-Topic: grub-mkconfig linux_xen: Fix quadratic algorithm for sorting
 menu items
Thread-Index: UGSf0pzUBdTgYTvAqJYK7vc4LOjpcA==
Received-SPF: pass client-ip=167.114.26.124; envelope-from=compudj@efficios.com;
 helo=mail.efficios.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 13 Jun 2022 14:00:28 -0000

----- On Jun 10, 2022, at 4:00 PM, Jason Andryuk jandryuk@gmail.com wrote:

> On Thu, Jun 9, 2022 at 2:50 PM Mathieu Desnoyers
> <mathieu.desnoyers@efficios.com> wrote:
>>
>> The current implementation of the 20_linux_xen script implements its
>> menu items sorting in bash with a quadratic algorithm, calling "sed",
>> "sort", "head", and "grep" to compare versions between individual lines,
>> which is annoyingly slow for kernel developers who can easily end up
>> with 50-100 kernels in their boot partition.
>>
>> This fix is ported from the 10_linux script, which has a similar
>> quadratic code pattern.
>>
>> [ Note: this is untested. I would be grateful if anyone with a Xen
>>   environment could test it before it is merged. ]
> 
> Hi, Mathieu,
> 
> I tested by manually applying patch 2/5 on top of Fedora 36's
> installed /etc/grub.d/20_linux_xen, and manually applying patch 1/5 to
> /usr/share/grub/grub-mkconfig_lib.  It seems to generate grub.cfg
> menuentry-ies in the correct order.

Noted. Added your Tested-by to patch 2/5. Thanks!

> 
> Note for patch 1/5, it's best practice to use "$@" with the double
> quotes to prevent word splitting of arguments.  Doesn't really matter
> for that function at this time though.

I'll update patch 1/5 with this change. It's best practice indeed. I notice
that there are quite a few other places in grub-mkconfig_lib.in that do
follow this best practice though.

Thanks,

Mathieu

> 
> Regards,
> Jason

-- 
Mathieu Desnoyers
EfficiOS Inc.
http://www.efficios.com

