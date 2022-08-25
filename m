Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oR7qM-0004Oe-Pj
	for mharc-grub-devel@gnu.org; Thu, 25 Aug 2022 04:04:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48060)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1oR7qF-0004MA-WF
 for grub-devel@gnu.org; Thu, 25 Aug 2022 04:03:58 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:29231)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1oR7qC-0003kn-Un
 for grub-devel@gnu.org; Thu, 25 Aug 2022 04:03:54 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1661414630;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=e+q/Cg12QioaQIMcJvjBPWQm7QVoaoQ3gUxvrq91mWc=;
 b=i8bsmKfaH2tbyr4sbDEdJ45UfA9Nc38EGHnpBrYAhXKdzYwKm5e+5EfLm29YkVl3avjLdQ
 VkET6hoX5ra69YrQLKJKP05oHQkv2fjlvZT3PA+RwTtHzjGmuFUPOZvgv1U0ujm8Hpi/iv
 OLHnUrDAU+Y9efgv76WXs0SCQ91pA1A=
Received: from mimecast-mx02.redhat.com (mx3-rdu2.redhat.com
 [66.187.233.73]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-600-7lngyquXNnm8G5XjOHkOYg-1; Thu, 25 Aug 2022 04:03:49 -0400
X-MC-Unique: 7lngyquXNnm8G5XjOHkOYg-1
Received: from smtp.corp.redhat.com (int-mx07.intmail.prod.int.rdu2.redhat.com
 [10.11.54.7])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id DDC0138041DC
 for <grub-devel@gnu.org>; Thu, 25 Aug 2022 08:03:48 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.39.195.82])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id B48271415117
 for <grub-devel@gnu.org>; Thu, 25 Aug 2022 08:03:48 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id 4C8631800082; Thu, 25 Aug 2022 10:03:46 +0200 (CEST)
Date: Thu, 25 Aug 2022 10:03:46 +0200
From: Gerd Hoffmann <kraxel@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] term/serial: Add support for PCI serial devices
Message-ID: <20220825080346.7w5ioaexe4ogbd7l@sirius.home.kraxel.org>
References: <YwYLQ0YUNq387CzN@worktop.programming.kicks-ass.net>
MIME-Version: 1.0
In-Reply-To: <YwYLQ0YUNq387CzN@worktop.programming.kicks-ass.net>
X-Scanned-By: MIMEDefang 2.85 on 10.11.54.7
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.133.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-List-Received-Date: Thu, 25 Aug 2022 08:03:59 -0000

  Hi,

> GRUB_SERIAL_COMMAND="serial --port=0x40a0 --speed=115200"

> +  grub_snprintf (com_names[i], sizeof (com_names[i]), "pci%d", i);

So this patch goes register the device(s) as 'pciN', so you don't have
to figure the ioport but can just use 'serial pci0' ?

take care,
  Gerd


