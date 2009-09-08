Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mkvql-0002K9-TQ
	for mharc-grub-devel@gnu.org; Tue, 08 Sep 2009 04:14:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mkvqi-0002Iq-KM
	for grub-devel@gnu.org; Tue, 08 Sep 2009 04:14:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mkvqd-0002Gm-Fv
	for grub-devel@gnu.org; Tue, 08 Sep 2009 04:14:47 -0400
Received: from [199.232.76.173] (port=55650 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mkvqd-0002Gc-5g
	for grub-devel@gnu.org; Tue, 08 Sep 2009 04:14:43 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:41649)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mkvqc-0003ZL-5C
	for grub-devel@gnu.org; Tue, 08 Sep 2009 04:14:42 -0400
Received: by fxm26 with SMTP id 26so2552394fxm.42
	for <grub-devel@gnu.org>; Tue, 08 Sep 2009 01:14:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=xnjbR/6YjlzltgSqjomHVgetleVoYxPcOGwkgPuIZf4=;
	b=IF7P7fOeUYAG2sE7jY5K/ILLM1L3R+l4JXA+7gcV5SO9N/RSolIBuGJxYwo2Q4O9bc
	fjHn8xmGeN/xWs0ht/AeeiAV7+wu9dqCzlpsPvqg7wECOcHSNs+95Liav5fq9s2aHW4o
	YGlMD5ImyZWwjWtLmvuERClK3lyNsAZim6Qjg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=a/XHUxbZuiBVp4CbK04lqMKXQhZDD4Ow5yyVNmCD+zVdb3niIcy/HMsG43k3Q1HoiI
	DGe8hjmfaFFWhbY1/v1elGeeMbIGtfj/RrvRrwpcQ17yh5yat9LtCoUJ+JJmQTbtIcss
	hvzP2nDjMK5EMyOEe9wkxeg2JxFKJu6evX49o=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.222.15 with SMTP id u15mr8090746fgg.33.1252397679528; Tue, 
	08 Sep 2009 01:14:39 -0700 (PDT)
In-Reply-To: <ca0f59980909070310x697701d0y5e3de7d5dd8783c8@mail.gmail.com>
References: <ca0f59980909070310x697701d0y5e3de7d5dd8783c8@mail.gmail.com>
Date: Tue, 8 Sep 2009 10:14:39 +0200
X-Google-Sender-Auth: e08c51e893affab0
Message-ID: <a5d587fb0909080114s3f914652va09dfec47df50101@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (second draft)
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
X-List-Received-Date: Tue, 08 Sep 2009 08:14:49 -0000

2009/9/7 Bean <bean123ch@gmail.com>:
> Hi,
>
> After considering the discussion of first post, I come up with the
> second draft for new menu interface implementation.
>
> First, the basic drawing unit is now region, there are four types:
>
> text
> Single line of text, have alignment attribute.
>
> image
> An image, have scaling and alignment attribute.
>
> rect
> A rectangle area filled with background color.
>
> viewport
> A viewport in the container box. This is used for strolling.
>
> The whole ui are composed of the above regions, components add their
> drawing regions to a global tree which handles region updates for
> them.
>
> One of the shortcoming of Colin's graphic patch is that the update
> process is not optimized. The screen flickers a lot without double
> buffer. Double buffer eats up a lot of memory, which is a problem in
> platforms like OpenFirmware. And even with double buffer, the
> redrawing process takes time and response is quite slow. The new menu
> interface split ui into small regions which uses different update
> strategy, and redraw only the necessary regions.
>
> Component is the basic unit for interaction. Each component has a flag
> that indicate if it can receive input focus. The last component with
> input focus will be the current input, you can use a hotkey like
> ctrl-tab to switch to other component.
>
> Some of the components:
>
> label
> Text label, it consist of text region.
>
> image
> Image, it consist of image region.

How does an image map to other menu rendering like: text-only, dumb terminal ?

You can render a menu item that has an image and text in both but
image would not show without graphics. The style may turn off  the
text if graphics is available.

IMHO images need not be available separately. You can put them in the
background of an element or as an icon to text+icon label element. The
style then specifies in which direction from icon the text is shown
(hidden, over the center, above, below, left, right ..).

>
> frame
> Window frame. This is normally used by other component to draw the
> border, it consist of multiple image and/or rect region.
>
> panel
> Layout manager. It can have a scrollbar when the actual content is
> bigger than the window size. it consist of viewport region.

How does a frame differ from a panel?

>
> text
> Multi-line text box. It has a frame and a text box in the center.

Why another frame ? We have a frame component already.

>
> edit
> Single line edit box. It has a frame and an edit box in the center.
> Has input focus.

Another frame?
Is this even needed? The only editable thing in gfxterm is multiline -
the whole menu entry.

>
> menu
> Menu box. It has a frame, a panel for layout control, and multiple
> menu items. Has input focus.

Is this even needed? The menu is always generated by a script so there
is no problem if multiple elements are used in the default menu and it
can be customized if it is not a fixed element.

>
> term
> Terminal emulator. It has a frame and a two dimension edit box in the
> center. Has input focus.
>

Thanks

Michal


