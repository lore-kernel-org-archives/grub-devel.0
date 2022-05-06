Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nmxar-00016h-3v
	for mharc-grub-devel@gnu.org; Fri, 06 May 2022 09:02:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51844)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1nmxaj-000161-F8
 for grub-devel@gnu.org; Fri, 06 May 2022 09:01:54 -0400
Received: from us-smtp-delivery-74.mimecast.com ([170.10.129.74]:58361)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1nmxag-0005gF-Rw
 for grub-devel@gnu.org; Fri, 06 May 2022 09:01:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1651842110;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=RZtanXhUM1QV8iOkwFWKrKmXttFxD5L78U1naXe5ScU=;
 b=fLF+xyqf8XF9VL+hwCLZB5YKe2vFloehYBdJ6tJdVlk2X9Kr1bxbF/QrFdmBS9W726afG+
 2+4ckaPjsHN/UeMAtP743eYjh4O2uJSOAEprOiFG9vkM0PWyey/rPGu7jjivrgaQjim6hK
 7su2VgpyfmSq/nFaFJ7+lUOS3fV7a4A=
Received: from mimecast-mx02.redhat.com (mx3-rdu2.redhat.com
 [66.187.233.73]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-131-I9rYyb7fNmKngNsZjZDPYQ-1; Fri, 06 May 2022 09:01:41 -0400
X-MC-Unique: I9rYyb7fNmKngNsZjZDPYQ-1
Received: from smtp.corp.redhat.com (int-mx10.intmail.prod.int.rdu2.redhat.com
 [10.11.54.10])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 1BBE63C1022E;
 Fri,  6 May 2022 13:01:41 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.39.192.13])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id 601EF40F160;
 Fri,  6 May 2022 13:01:40 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id BC93F1800393; Fri,  6 May 2022 15:01:38 +0200 (CEST)
Date: Fri, 6 May 2022 15:01:38 +0200
From: Gerd Hoffmann <kraxel@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v2] efi: Set text-mode console resolution to maximum
 supported
Message-ID: <20220506130138.hvcrtfrn3g7mua2l@sirius.home.kraxel.org>
References: <20220506120658.1450361-1-development@efficientek.com>
MIME-Version: 1.0
In-Reply-To: <20220506120658.1450361-1-development@efficientek.com>
X-Scanned-By: MIMEDefang 2.85 on 10.11.54.10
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
X-List-Received-Date: Fri, 06 May 2022 13:01:56 -0000

  Hi,

> v2: Fix to query each mode instead of just the current mode

Oh, right, that is another one ...

> +  /* Set text-mode resolution to maximum supported */
> +  o = grub_efi_system_table->con_out;
> +  for (i=0, columns_max=0, rows_max=0, mode_max=0; i < o->mode->max_mode; i++)
> +    if (GRUB_EFI_SUCCESS == efi_call_4 (o->query_mode, o, i,
> +                                       &columns, &rows)
> +       && (columns_max * rows_max) < (columns * rows))

... but I meant that this condition always evaluates to true because you
never update columns_max and rows_max ...

> +      mode_max = i;

... so mode_max is o->mode->max_mode - 1 at this point no matter what.

take care,
  Gerd


