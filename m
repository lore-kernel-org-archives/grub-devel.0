Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mujck-00005k-JN
	for mharc-grub-devel@gnu.org; Mon, 05 Oct 2009 05:12:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mujci-0008WC-HO
	for grub-devel@gnu.org; Mon, 05 Oct 2009 05:12:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mujcf-0008UO-0w
	for grub-devel@gnu.org; Mon, 05 Oct 2009 05:12:52 -0400
Received: from [199.232.76.173] (port=39509 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mujce-0008UB-Nv
	for grub-devel@gnu.org; Mon, 05 Oct 2009 05:12:48 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:40745)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mujce-0005Dl-BW
	for grub-devel@gnu.org; Mon, 05 Oct 2009 05:12:48 -0400
Received: by fxm1 with SMTP id 1so2325963fxm.31
	for <grub-devel@gnu.org>; Mon, 05 Oct 2009 02:12:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=3yFp6TjMIoRBGJlrrKrwIuxAQoKcbOGZ35HfSEz6dTo=;
	b=sJlfRnm+67DMqNLDBw2HaaMz4cQhj5T+v6Z2D+GyNJbaV7kZ21d/uWp3fYbdVQWiru
	cE471IVSkb2ko21vsojWuskfjgw8tpLwRRlcKKKu+6ZS5RUG9Yk2LszwCfgELSTHu4Ht
	8Qd5JX08+V3TTS55JkfoDRxfz22n/4RXEpoDM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=ipLpNxYBPiZW6kiODxJ2a3xVah7mtGTkR8KGfGIFfi3ueKsZENsNt3doVfxq+iJp5p
	WSzJeBNF0wGo/UqdQRuOGrJZ/qDN20k3zQ7INAmnSnVyHNJHH7rSR0dj9iU9eZ3c+oyr
	EKA/x8TSfBUDDFXaw3iTiFjKBqslLd3RFftfE=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.174.2 with SMTP id w2mr5093224fge.0.1254733967331; Mon, 05 
	Oct 2009 02:12:47 -0700 (PDT)
In-Reply-To: <ca0f59980910042201s132ec195u61846087b12e736a@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910010922gf2e793axe1b27ca85aa2cc19@mail.gmail.com>
	<a5d587fb0910020342m44cdb682scb245db68d9219f3@mail.gmail.com>
	<ca0f59980910030825r2dac5e9bydc365f5df4041e4f@mail.gmail.com>
	<a5d587fb0910031534w751233aj848e750eaf36962f@mail.gmail.com>
	<ca0f59980910032127u3074582ai22cf9f7c3f7fdc04@mail.gmail.com>
	<a5d587fb0910040422y1b05dac8xe33fd3f5697d209c@mail.gmail.com>
	<ca0f59980910040654j4beecb79hcaad85ef1f23df6b@mail.gmail.com>
	<a5d587fb0910041457k2d0c49e5h5847198a6aca57ab@mail.gmail.com>
	<ca0f59980910042201s132ec195u61846087b12e736a@mail.gmail.com>
Date: Mon, 5 Oct 2009 11:12:47 +0200
X-Google-Sender-Auth: bd4c6ef93cbae5e0
Message-ID: <a5d587fb0910050212m32e6feb0y3cf608d401909df@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Mon, 05 Oct 2009 09:12:52 -0000

2009/10/5 Bean <bean123ch@gmail.com>:
> On Mon, Oct 5, 2009 at 5:57 AM, Michal Suchanek <hramrach@centrum.cz> wrote:
>> There are panels above it so it is not left to right.
>>
>> The margin should increase the outer size of the widget so that when
>> space is allocated for it the margin is taken into account but not
>> stick it to the bottom. That's what alignment (valign) is for.
>
> Hi,
>
> To add space between widgets whose location is calculated by layout
> manger, use hspace and vspace, margin_bottom is used to indicate that

It does not add space between the elements contained in a panel and
the border of the panel.

Thanks

Michal


