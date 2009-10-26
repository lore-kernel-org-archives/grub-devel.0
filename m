Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N2UFg-0002Ar-Uj
	for mharc-grub-devel@gnu.org; Mon, 26 Oct 2009 14:25:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N2UFf-00028D-9E
	for grub-devel@gnu.org; Mon, 26 Oct 2009 14:25:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N2UFZ-0001zb-Th
	for grub-devel@gnu.org; Mon, 26 Oct 2009 14:25:06 -0400
Received: from [199.232.76.173] (port=48609 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N2UFZ-0001zW-Lz
	for grub-devel@gnu.org; Mon, 26 Oct 2009 14:25:01 -0400
Received: from mail-pw0-f47.google.com ([209.85.160.47]:40254)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N2UFZ-00014s-BW
	for grub-devel@gnu.org; Mon, 26 Oct 2009 14:25:01 -0400
Received: by pwj10 with SMTP id 10so3467565pwj.26
	for <grub-devel@gnu.org>; Mon, 26 Oct 2009 11:24:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=dW+81IPiaTQIxgsFXC/xfjB157iPcaMNrDUhU8CaZ7o=;
	b=dWAK8J6viNiXuRHregDVXjowlA95faojreGPOeSQHkRXc0adsG3xYIsCQNDkVh2vsU
	yQOh/ODXmZrigGAqSPj4iabDnA8OoYnOGfDEamRWVxyaRgCMVqxhaQQRHaGlQ0w+IIf4
	uzdcHfNHEkcZO2AfSABSupKTdwNx9wxpZVKu0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=DoO2xk7287d7mi7X0Mbn+EYQRqCl6KDBZMIRQ9Y/j3qPlADI8eb4nw995axkphIxDq
	bLOzj42jmCWSLFF5FUSpS16kDCvOmvMNV1dK7SP/xSR6uLG7yXLvAuMH7ecogT9XqBIv
	35eTAG3LKPjZ7SWs3M/C984AJ1LpVaTmrtvJk=
MIME-Version: 1.0
Received: by 10.140.140.19 with SMTP id n19mr120668rvd.243.1256581499430; Mon, 
	26 Oct 2009 11:24:59 -0700 (PDT)
In-Reply-To: <48f46e890910250727g6bb5b762oeb8ca94f684b1cca@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910202045l44646f23h511567c3b5d32878@mail.gmail.com>
	<a5d587fb0910211347p609f5aecj5f518d3c522557dd@mail.gmail.com>
	<ca0f59980910212134y2c4dd2b8pc2527d898ead34a9@mail.gmail.com>
	<a5d587fb0910220041u54517d8cm3af9eeb93b491e01@mail.gmail.com>
	<ca0f59980910220115gfdcdd43sc44a7515f477a390@mail.gmail.com>
	<48f46e890910222259t1c8508b3h413d69020a373f32@mail.gmail.com>
	<ca0f59980910230031j6bdeb36em1f5422cca6f0d2d5@mail.gmail.com>
	<48f46e890910240104o47421525o2cb7013a12696dc3@mail.gmail.com>
	<48f46e890910250727g6bb5b762oeb8ca94f684b1cca@mail.gmail.com>
Date: Tue, 27 Oct 2009 02:24:59 +0800
Message-ID: <ca0f59980910261124k7c9fb2ej2247174fb34995f@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Mon, 26 Oct 2009 18:25:07 -0000

Hi,

Update:

Support transparent icon.

Support command history for term widget, up/down move through history,
ctrl-p/ctrl-n move to previous output lines. you can use history
property to set the number of history lines:

term {
  history = 10
}

If history is not set, default value of 20 is used, history = 0 means
unlimited history.

Support two menu style, you can pop up sub menu alongside parent, or
display it in full screen. Menu style can't be changed dynamically,
but you can edit menu.cfg to select them:

This show sub menu alongside parent:
menu_create menu_template item_template

This shows sub menu full screen:
menu_create menu_template1 item_template

The templates are defined in menu.txt:

menu_template {
  panel {
    class = frame
  }
}

menu_template1 {
  panel {
    absolute = 1
    width = 100%
    height = 100%

    panel {
      id = __child__
      class = frame
      valign = center
      halign = center
      extend = 1
    }
  }
}

-- 
Bean

My repository: https://launchpad.net/burg


