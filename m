Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nw0BO-00023Z-HY
	for mharc-grub-devel@gnu.org; Tue, 31 May 2022 07:37:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56658)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1nw0BN-0001zi-0p
 for grub-devel@gnu.org; Tue, 31 May 2022 07:37:05 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:33064)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1nw0BJ-0005bQ-Kn
 for grub-devel@gnu.org; Tue, 31 May 2022 07:37:03 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1653997020;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=/xTr3pI0guAhfuXBsVSdZ1OeuLx6omCRfrqQR40ylgY=;
 b=GUQJGYmtlG4xZoZu63o6ZTiSbpXK2Rlsg5JNJih4/T6ULTcpwSvCV0Dc/d0bbwKo9lKFwR
 kAYS5D0et5NHAx42TcE+v1FM+ezGqqPU9xcqsapW327ufebx8oRcnG+uyV8HtnKs6b5YMd
 7Y4GjO0b3oc3uTaE6AYEfHNfBQ0sQRM=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-663-oAMxAiJ9P-qlzRE5n87CHA-1; Tue, 31 May 2022 07:36:57 -0400
X-MC-Unique: oAMxAiJ9P-qlzRE5n87CHA-1
Received: from smtp.corp.redhat.com (int-mx04.intmail.prod.int.rdu2.redhat.com
 [10.11.54.4])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id E50DD811E84;
 Tue, 31 May 2022 11:36:56 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.39.192.41])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id B25F82026D64;
 Tue, 31 May 2022 11:36:56 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id 1A2CC180039C; Tue, 31 May 2022 13:36:55 +0200 (CEST)
Date: Tue, 31 May 2022 13:36:55 +0200
From: Gerd Hoffmann <kraxel@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Zhang Boyang <zhangboyang.id@gmail.com>
Subject: Re: [PATCH 1/2] font: Add font scaling feature to
 grub_font_draw_glyph()
Message-ID: <20220531113655.n3wamp4iaar7gyoe@sirius.home.kraxel.org>
References: <20220531104450.427508-1-zhangboyang.id@gmail.com>
MIME-Version: 1.0
In-Reply-To: <20220531104450.427508-1-zhangboyang.id@gmail.com>
X-Scanned-By: MIMEDefang 2.78 on 10.11.54.4
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=kraxel@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 31 May 2022 11:37:05 -0000

  Hi,

> +      /* FIXME: Scale bitmap pixel by pixel is slow */

So how about doing the scaling when loading the font,
so you have to do it only once?

take care,
  Gerd


