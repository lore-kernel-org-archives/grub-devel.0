Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNe1r-0007gq-8R
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2022 12:05:15 -0500
Received: from eggs.gnu.org ([209.51.188.92]:34766)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pjones@redhat.com>) id 1nNe1o-0007d1-Jr
 for grub-devel@gnu.org; Fri, 25 Feb 2022 12:05:13 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:33156)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pjones@redhat.com>) id 1nNe1k-00067q-1m
 for grub-devel@gnu.org; Fri, 25 Feb 2022 12:05:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1645808706;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Z9MsxTv2FJFZuXtx6Pesa8/D2s1sWxlKD1kLOqhb52A=;
 b=MejgSWDnhR5gE7LpOg79O7SOT7xVWR4z4qOvMCdhyQxVroRKNinyJepBwzdgvUTNeWNNKX
 gJ3SEz6V9AvQ9dCKsseGN/I/szJoQPddMyHENaeXm8ySiqH3dh7J2C3KkZxtZIb55p2sJO
 KIOrT7KwfgZ7YgLTcQ9trDSlw0tX95o=
Received: from mimecast-mx01.redhat.com (mimecast-mx01.redhat.com
 [209.132.183.4]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-674-qY2xCaNSO8yx6hZTihj0Vg-1; Fri, 25 Feb 2022 12:05:02 -0500
X-MC-Unique: qY2xCaNSO8yx6hZTihj0Vg-1
Received: from smtp.corp.redhat.com (int-mx07.intmail.prod.int.phx2.redhat.com
 [10.5.11.22])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx01.redhat.com (Postfix) with ESMTPS id ACB40800425;
 Fri, 25 Feb 2022 17:05:01 +0000 (UTC)
Received: from redhat.com (unknown [10.2.16.219])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id 10E07106F96B;
 Fri, 25 Feb 2022 17:04:57 +0000 (UTC)
Date: Fri, 25 Feb 2022 12:04:56 -0500
From: Peter Jones <pjones@redhat.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Javier Martinez Canillas <javierm@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Axtens <dja@axtens.net>, Robbie Harwood <rharwood@redhat.com>
Subject: Re: [PATCH] Retire ChangeLog-2015
Message-ID: <20220225170455.m2t44rrc3vswkvp5@redhat.com>
References: <20220224215010.872285-1-pjones@redhat.com>
 <20220224215558.1248126-1-pjones@redhat.com>
 <aad4b76f-d009-8d53-4884-970c0515ec6d@redhat.com>
 <20220225120348.zofuoe4njt4wfrgo@tomti.i.net-space.pl>
MIME-Version: 1.0
In-Reply-To: <20220225120348.zofuoe4njt4wfrgo@tomti.i.net-space.pl>
User-Agent: NeoMutt/20180716
X-Scanned-By: MIMEDefang 2.84 on 10.5.11.22
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=pjones@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pjones@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 25 Feb 2022 17:05:13 -0000

On Fri, Feb 25, 2022 at 01:03:48PM +0100, Daniel Kiper wrote:
> On Fri, Feb 25, 2022 at 11:33:09AM +0100, Javier Martinez Canillas wrote:
> > Hello Peter,
> >
> > Thanks a lot for your patch.
> >
> > On 2/24/22 22:55, Peter Jones wrote:
> > > ChangeLog-2015 has been untouched for over 7 years now, and any
> > > information in it is purely for historical purposes.  At the same time,
> > > grepping for code winds up matching this file quite a bit, almost never
> > > accomplishing anything other than cluttering up your grep results.  We
> > > don't need this in the main repo, and "git show" will find it if you're
> > > looking at the old history of commits on some file.
> > >
> > > This patch deletes it.
> >
> > Yes, let's *please* get rid of this ChangeLog. It doesn't add any
> > value AFAICT and makes doing greps over the codebase much harder.
> >
> > > Signed-off-by: Peter Jones <pjones@redhat.com>
> > > Reviewed-by: Daniel Axtens <dja@axtens.net>
> > > Reviewed-by: Robbie Harwood <rharwood@redhat.com>
> >
> > Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
> 
> I agree with above but it requires more than just ChangeLog-2015 file
> removal. The file is referenced at least in Makefile.am.

I've sent a follow-up that fixes this as well.

> Additionally, may we consider addition of a script which generates
> ChangeLog file from the git log? I think we could steal it from here
> [1][2].

Feel free, but IMO that's unrelated to this patch, which just cleans up
old goo in the repo.

> And if we do that I think we could drop NEWS file too (it is
> referenced in README; so, it should be dropped from there too).

Again, fine with me, but unrelated to this. ChangeLog-2015 is /in
everyone's way/.

-- 
        Peter


