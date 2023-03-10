Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pajLn-0000oO-As
	for mharc-grub-devel@gnu.org; Fri, 10 Mar 2023 15:28:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pjones@redhat.com>) id 1pajLl-0000oD-KO
 for grub-devel@gnu.org; Fri, 10 Mar 2023 15:28:25 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pjones@redhat.com>) id 1pajLj-0003jW-Vf
 for grub-devel@gnu.org; Fri, 10 Mar 2023 15:28:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1678480102;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=tsxjJDVWVRva1HV2zlb8VgJDRPTQPl7GMl/AxmNl/5Q=;
 b=M39KLXZV4poBbv2Z9Bgn/j3nxEYR5EMtXNsnIVuPMLSDnYJiWjFbMGZnyOgs2u+xCajzmn
 1qcBTV84ZgG0/+zvyJ9MlQriG+qTWn7Wm64AkVrQkgj2PlT3hDjVmT7wVk2zjkyHPChyQi
 LRLuyok53DZrM4DIyKtnLP+us3DLKQk=
Received: from mimecast-mx02.redhat.com (mx3-rdu2.redhat.com
 [66.187.233.73]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-661-jJqWW20JPuajVJlkT2CIaQ-1; Fri, 10 Mar 2023 15:27:16 -0500
X-MC-Unique: jJqWW20JPuajVJlkT2CIaQ-1
Received: from smtp.corp.redhat.com (int-mx06.intmail.prod.int.rdu2.redhat.com
 [10.11.54.6])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id CBE062999B21;
 Fri, 10 Mar 2023 20:27:15 +0000 (UTC)
Received: from redhat.com (unknown [10.2.17.7])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id 2AB882166B26;
 Fri, 10 Mar 2023 20:27:15 +0000 (UTC)
Date: Fri, 10 Mar 2023 15:27:13 -0500
From: Peter Jones <pjones@redhat.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org,
 Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [RFC PATCH] gdb: Add more support for debugging on EFI platforms
Message-ID: <26ffb698-9dc5-405c-b916-5a84218f0fd2@uncooperative.org>
References: <20230227213526.2379718-1-development@efficientek.com>
 <jlgzg8lpm2z.fsf@redhat.com>
MIME-Version: 1.0
In-Reply-To: <jlgzg8lpm2z.fsf@redhat.com>
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.6
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pjones@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 10 Mar 2023 20:28:25 -0000

On Thu, Mar 09, 2023 at 06:00:04PM -0500, Robbie Harwood wrote:
> Glenn Washburn <development@efficientek.com> writes:
> >  2. Why should the load command not be printed when secure boot is enabled?
> >    * This was also requested by Daniel, I assume because of infomation leakage
> >      that may be a security concern.
> 
> I seem to have also missed Daniel's reply about this earlier, which was:
> 
> >> I think leaking info about the GRUB image addresses on the Secure
> >> Boot enabled systems is not the best idea. Or do you think having
> >> this feature enabled by default overweight potential dangers coming
> >> from its misuse?
> 
> I don't know how these could help an attacker.  They'd need access to
> console out to retrieve the values, and some way to send input... and
> that's basically physical presence: at the very least, if they have
> those, I imagine they'd just edit the menu entries, or drop to the grub
> shell.

I'd like to also point out that we currently don't have anything like
ASLR in the pre-boot space, nor much hope of meaningfully getting it,
and typically have an identity memory mapped.  So, a serious attacker
can take a workflow like:

1) make a rough guess what kind of system they're attacking - vendor,
   product line, minimum memory size, etc.
2) get two or three similar machines on ebay
3) build a certificate chain that's got the exact same topology and cert
   sizes as the real one
4) enroll that the normal way
5) rebuild the grub binary with the "should we print this line" test
   inverted, so it's literally 1 bit different (i.e. jz -> jnz)
6) sign it
7) watch the load patterns on each of those machines and build a pretty
   simple model for candidate addresses
8) try them all when trying to exploit whatever bug they've found,
   either on individual attempts or possibly multiple at once if
   they're clever

If they're also using the shotgun method of identifying targets - i.e.
they've already used some other technique to get root on a bunch of
machines and now they're trying to escalate however many they can to
have Secure Boot breakouts - they're going to have a fair degree of
success with this method, and hiding the addresses will be an incredibly
minor speed bump for them.

I think worrying about exposing load addresses on the console with open
source firmware and no ASLR is not worth the trouble.

-- 
        Peter


