Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nmvNV-0000m1-Ts
	for mharc-grub-devel@gnu.org; Fri, 06 May 2022 06:40:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52320)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1nmvNT-0000l6-RN
 for grub-devel@gnu.org; Fri, 06 May 2022 06:40:04 -0400
Received: from us-smtp-delivery-74.mimecast.com ([170.10.129.74]:30028)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1nmvNQ-0004ZV-HU
 for grub-devel@gnu.org; Fri, 06 May 2022 06:40:02 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1651833598;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=GC1ybw/1Aj55lnhpmw49ypJogyZrOB89A5gTLr/pETs=;
 b=V3XoP8c3EtpKcrIQTXLbhZ1XmG47u1jN/yszGn+Qd7gz4fKMudLbZ2vjiLOkHYdaS4bpHD
 XQ8VlZuSgu+AJ8zPvksMBbEkQVoej3ouUQh1SdeaGlHNX7H12euTlfbgdCj2aomEHV9Gtp
 6VRWe7C6UxDB+/V7j8AVqIq3InhKpcQ=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-235-Te-5hU4KMJ6EfuUDwGgIYQ-1; Fri, 06 May 2022 06:39:55 -0400
X-MC-Unique: Te-5hU4KMJ6EfuUDwGgIYQ-1
Received: from smtp.corp.redhat.com (int-mx08.intmail.prod.int.rdu2.redhat.com
 [10.11.54.8])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 09B1D833963;
 Fri,  6 May 2022 10:39:55 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.39.192.13])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id 1ED2CC2811A;
 Fri,  6 May 2022 10:39:54 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id 9F5571800393; Fri,  6 May 2022 12:39:52 +0200 (CEST)
Date: Fri, 6 May 2022 12:39:52 +0200
From: Gerd Hoffmann <kraxel@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH] efi: Set text-mode console resolution to maximum supported
Message-ID: <20220506103952.butnu2lrlkcx6kue@sirius.home.kraxel.org>
References: <20220506094617.1258175-1-development@efficientek.com>
MIME-Version: 1.0
In-Reply-To: <20220506094617.1258175-1-development@efficientek.com>
X-Scanned-By: MIMEDefang 2.85 on 10.11.54.8
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=kraxel@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.129.74; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-74.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 06 May 2022 10:40:04 -0000

  Hi,

> On some buggy EFI firmwares, GRUB is started with the console resolution
> set to the maximum but the output console EFI object has the mode set as
> 0, which is the minimum supported mode of 80x25 characters. This causes
> strange behavior at the GRUB shell where output can fill the screen, but
> the prompt is at line 80 in the middle of the screen.

This behavior might not be ideal, but it's clearly within the specs and
not buggy.  What firmware do you talk about btw?

> +  /* Set text-mode resolution to maximum supported */
> +  o = grub_efi_system_table->con_out;
> +  for (i=0, columns_max=0, rows_max=0, mode_max=0; i < o->mode->max_mode; i++)
> +    if (GRUB_EFI_SUCCESS == efi_call_4 (o->query_mode, o, o->mode->mode,
> +                                       &columns, &rows)
> +       && (columns_max * rows_max) < (columns * rows))
> +      mode_max = i;
> +
> +  efi_call_2 (o->set_mode, o, mode_max);

This is buggy.  It find the last entry in the mode list.  Which works by
pure luck because that happens to be the entry you want have in case the
list is sorted.

take care,
  Gerd


