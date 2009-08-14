Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mby2H-0002F3-Cb
	for mharc-grub-devel@gnu.org; Fri, 14 Aug 2009 10:45:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mby2F-0002Es-Ck
	for grub-devel@gnu.org; Fri, 14 Aug 2009 10:45:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mby2E-0002Eg-1J
	for grub-devel@gnu.org; Fri, 14 Aug 2009 10:45:38 -0400
Received: from [199.232.76.173] (port=49012 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mby2D-0002Ed-SP
	for grub-devel@gnu.org; Fri, 14 Aug 2009 10:45:37 -0400
Received: from ey-out-1920.google.com ([74.125.78.144]:59918)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mby2D-0005of-FE
	for grub-devel@gnu.org; Fri, 14 Aug 2009 10:45:37 -0400
Received: by ey-out-1920.google.com with SMTP id 5so459319eyb.24
	for <grub-devel@gnu.org>; Fri, 14 Aug 2009 07:45:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Tnq3366L5g+q3CPBtQHHRF8Qja90q/wcj+DVCalnPng=;
	b=tHPT2S/DLC6R9K86OVcGMpoAoSI6l/4O30MoAxwWx+7UDuZMYX3hzu5SHe0esGGCoi
	lu7kgqT82MGFbnxlqoTmmxDSAuK4HZEcm/10JVk7pBwx2P4zpnejiIB5yX+AZLgZR48h
	techSrSQqRfBQPOEReZOeoqBsT1VaqcFNHMlU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=v35b3Fkrj6gG0eoSZWSVpQu0dR2J1INa49Ys8X/14fK7S0oCFYXpGmCW9OINLHccAU
	T80XbPCL3yHisghiMKbCHAkllSqCIYZ8tN/jrrLpps6swGT4+YFqnIjBnbcpmbNnjolm
	Otje5M9sgtGn0dIxVqkUVkIfK/Ay8jTCL5QBA=
MIME-Version: 1.0
Received: by 10.210.81.3 with SMTP id e3mr952990ebb.18.1250261134337; Fri, 14 
	Aug 2009 07:45:34 -0700 (PDT)
In-Reply-To: <a5d587fb0908140704i2674ccf4r3422f5c0ba9aaf24@mail.gmail.com>
References: <a5d587fb0908140704i2674ccf4r3422f5c0ba9aaf24@mail.gmail.com>
Date: Fri, 14 Aug 2009 16:45:34 +0200
Message-ID: <d7ead6de0908140745m2dfc27cfn1615043e4eddbdb8@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Minor framebuffer cleanup patches
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 14 Aug 2009 14:45:39 -0000

On Fri, Aug 14, 2009 at 4:04 PM, Michal Suchanek<hramrach@centrum.cz> wrote=
:
> Hello
>
> I am sending the rest of framebuffer patches that were not included in
> the split by Vladimir.
>
> remove-dup-function.patch
>
> * video_fb.c: remove grub_video_fb_get_video_ptr which is duplicated in f=
butil.c
> * fbutil.c: copy the note from fbfill.c
I think the comment should go to video_fb.h to instruct future video
driver writers.
Could you create entries in the same format as Changelog
>
> rename-var.patch
>
> vbe.c: grub_video_vbe_setup rename local variable
> =A0- this should make the distinction between grub_vbe_mode_info_block
> and grub_video_mode_info clearer in this function
>
Perhaps best_mode_info should be renamed too, for consistency.
Other than this I'm ok with both patches.
> Thanks
>
> Michal
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


