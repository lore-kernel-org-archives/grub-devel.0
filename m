Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1noOUV-0003EB-Hy
	for mharc-grub-devel@gnu.org; Tue, 10 May 2022 07:57:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33476)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1noOUQ-0003Bn-Vs
 for grub-devel@gnu.org; Tue, 10 May 2022 07:57:19 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:59274)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1noOUO-0001v4-2P
 for grub-devel@gnu.org; Tue, 10 May 2022 07:57:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1652183834;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=u9EKTJ2Mt4P8XtQiD3gphi3H/3L5BF3PuP3X3Hi4v78=;
 b=TELxsr4hlMKsxFeBEu7rO541b66mQoF7qffn0Tn9lFKU9Ll5nXlKVfFtEtWKcXnjl+wv2C
 9BsXjg31TGQ9XynBmvJlpc3FOEXtE/Zl+Ma5+AamjX8bs8ZjKWCoI97wpFsobfro3jZyDu
 N3+q3ybKc+54Ko81gHXyMue7Au+6HhY=
Received: from mimecast-mx02.redhat.com (mx3-rdu2.redhat.com
 [66.187.233.73]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-269-gxYPrVhlNqyqyudoYbrhhA-1; Tue, 10 May 2022 07:57:10 -0400
X-MC-Unique: gxYPrVhlNqyqyudoYbrhhA-1
Received: from smtp.corp.redhat.com (int-mx05.intmail.prod.int.rdu2.redhat.com
 [10.11.54.5])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 42A34395AFF4;
 Tue, 10 May 2022 11:57:10 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.39.195.194])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id 93311815A;
 Tue, 10 May 2022 11:57:09 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id 2845618000A3; Tue, 10 May 2022 13:57:08 +0200 (CEST)
Date: Tue, 10 May 2022 13:57:08 +0200
From: Gerd Hoffmann <kraxel@redhat.com>
To: Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] efi: Set text-mode console resolution to maximum supported
Message-ID: <20220510115708.s2sd6kxmb5mlexov@sirius.home.kraxel.org>
References: <20220506094617.1258175-1-development@efficientek.com>
 <20220506103952.butnu2lrlkcx6kue@sirius.home.kraxel.org>
 <20220506195915.2d4f9de3@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
In-Reply-To: <20220506195915.2d4f9de3@crass-HP-ZBook-15-G2>
X-Scanned-By: MIMEDefang 2.79 on 10.11.54.5
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=kraxel@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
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
X-List-Received-Date: Tue, 10 May 2022 11:57:20 -0000

On Fri, May 06, 2022 at 07:59:15PM -0500, Glenn Washburn wrote:
> Hi Gerd,
> 
> Thanks for taking a look at the patch.
> 
> On Fri, 6 May 2022 12:39:52 +0200
> Gerd Hoffmann <kraxel@redhat.com> wrote:
> 
> >   Hi,
> > 
> > > On some buggy EFI firmwares, GRUB is started with the console resolution
> > > set to the maximum but the output console EFI object has the mode set as
> > > 0, which is the minimum supported mode of 80x25 characters. This causes
> > > strange behavior at the GRUB shell where output can fill the screen, but
> > > the prompt is at line 80 in the middle of the screen.
> > 
> > This behavior might not be ideal, but it's clearly within the specs and
> > not buggy.  What firmware do you talk about btw?
> 
> I have only a cursory understanding of the spec and fairly new to EFI.
> Could you elaborate on which spec(s) and where this behavior is
> described? 

Well, 80x25 is the only text mode which must be supported by the
firmware.  Supporting larger modes is optional.

I think the firmware is also free to choose the default text mode,
and the implementations I've seen so far seem to be conservative
and use 80x25 or 80x50 by default even in case the screen is larger.

> Trying to make sense of your assertion, my inexperienced reading of
> some relevant (but perhaps not all relevant) portions of the spec lead
> me to conclude that this behavior may not violate the spec because the
> spec isn't very clear on this. For instance, looking at the UEFI 2.9
> version of the spec in section 12.4 on page 454 in table 12-4 "EFI
> Cursor Location/Advance Rules" there is reference to "bottom of the
> display". What is the display? Does being in a particular "mode" of
> cols x rows dimensions encompass all the pixels of the physical screen?
> If it doesn't, is the display all the pixels or just the ones being
> used for the columns x rows character output of a particular mode?

Typically text mode uses a windows centered on the GOP.  That is at
least what standared edk2 is doing and also the behavior you can see
when using ovmf in qemu.

> To be more verbose as to the issue I'm seeing, the computer boots to
> GRUB with the display resolution at native, 1920x1080, but only uses
> what appears to be the top left 800x600 pixels for the 80x25 text mode
> _initially_. So running "lsmod", for instance, uses the full height of
> the screen when outputing text and the screen starts scrolling at the
> bottom of the screen. But when it finished the GRUB shell prompt is
> about midway down from the top and typing overwrites some of lsmod
> output.

That sounds buggy indeed.  I've never seen such behavior on a graphical
screen.  It sounds like the behavior I see when using efi shell on a
serial console with the xterm having more lines than efi text mode.

> I'm also curious if anyone has seen issues with the largest area text
> mode mode. Is there a problem with doing that this patch intends?

Hmm, good question.  Can't see problems offfhand, but you never know
what corner cases people run into.

> Ultimately, I think it would be nice to have a key sequence that
> raises and lowers the mode so that if the largest mode is not usable
> for some reason, the user has a blind way out. I've created another
> patch to add a command called efitextmode, which is very similar to the
> EFI Shell's "mode" command. But that doesn't solve the issue just
> mentioned.

Adding a command for that sounds like a better option, it's much easier
for users to deal with it should this cause any problems because you
only need to change the config file, not recompile the bootloader.

The command could also accept 'min' and 'max' as argument (in addition
to specific modes).

take care,
  Gerd


