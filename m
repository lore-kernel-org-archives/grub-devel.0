Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MsCpq-0008RQ-Lp
	for mharc-grub-devel@gnu.org; Mon, 28 Sep 2009 05:47:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MsCpn-0008Qq-3D
	for grub-devel@gnu.org; Mon, 28 Sep 2009 05:47:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MsCpj-0008QD-VB
	for grub-devel@gnu.org; Mon, 28 Sep 2009 05:47:53 -0400
Received: from [199.232.76.173] (port=53721 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MsCpj-0008Py-N1
	for grub-devel@gnu.org; Mon, 28 Sep 2009 05:47:51 -0400
Received: from fg-out-1718.google.com ([72.14.220.158]:18753)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MsCpj-000648-0H
	for grub-devel@gnu.org; Mon, 28 Sep 2009 05:47:51 -0400
Received: by fg-out-1718.google.com with SMTP id e21so589093fga.12
	for <grub-devel@gnu.org>; Mon, 28 Sep 2009 02:47:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=29Tnr6DzisUy2cU7tJxsG1u9+dwHTMPFW0HFNNZPhps=;
	b=nuHPynGOTb557Jzo7LeQJSogVwcl5eVChzeisO04VNzpPvx4Kugsng8ttIupMbmMbM
	Nr50RyLQ89eqXdPof56Qcr08XL/2t3FythZ+VqsTtF9AZArj7jmZRoDiiQCuREenPOiJ
	MU3ou0zNwgJirg86M2HWPew9iGZ3wq5kcEVyE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=MPUlLLphTqCqjIIonlCuKySxqaPdfflNRKHixcnDFNct0Y41lXIWMHR8PJa9kKCdkz
	oAUuiqBszaJ0oY4HqqAFVBMFZe+17ijYD+RGHKIQiPi89kLWYpSFxx3or+VyHmLYbUbN
	KPEmjgn3wms3gZf5hciyFadUBkD2NpulRuWoI=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.16.9 with SMTP id 9mr3203378fgp.8.1254131269597; Mon, 28 
	Sep 2009 02:47:49 -0700 (PDT)
In-Reply-To: <ca0f59980909272048m75ac1deen9d000fad5604c27d@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980909250302v5b8064f9jf05e2b31ed3d8dcd@mail.gmail.com>
	<a5d587fb0909250313l7619ade4u1ffe73c0a145779a@mail.gmail.com>
	<ca0f59980909250319j48350caahc7f509ab25e4eaa1@mail.gmail.com>
	<a5d587fb0909250337m54bcc6qe42bee4962ce8d65@mail.gmail.com>
	<ca0f59980909250845u3e524b2ekcc54bb6d2cd51cba@mail.gmail.com>
	<a5d587fb0909270912u43e4882bpd05250fd93ff7ca0@mail.gmail.com>
	<ca0f59980909271133p633a34d7s2d4c92a86390291f@mail.gmail.com>
	<a5d587fb0909271346r776d59a3xcbb2ecabf4069b7f@mail.gmail.com>
	<ca0f59980909272048m75ac1deen9d000fad5604c27d@mail.gmail.com>
Date: Mon, 28 Sep 2009 11:47:49 +0200
X-Google-Sender-Auth: 8f7077a0dc32a64e
Message-ID: <a5d587fb0909280247r4ed44414r986e17fd96bb1364@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Mon, 28 Sep 2009 09:47:55 -0000

2009/9/28 Bean <bean123ch@gmail.com>:
> On Mon, Sep 28, 2009 at 4:46 AM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>> Does that mean that now the units are characters in text mode and
>> pixels in graphics when specified separately?
>
> Hi,
>
> No, the default unit is still character. In fact, I've removed to "p"
> unit that's specific to graphic
> mode, now if you want to set pixel size, you need to use the '/'
> method like 100/1 (100 pixels in graphic mode, 1 in text mode).

That sounds reasonable.

>
>> Also when the vspace is set to 1 instead of 5/0 the text does not fit
>> into the panel but is still drawn. The widgets should really use
>> viewport for drawing to avoid these overflows. Unfortunately, this is
>> probably not available in text mode but it should not be hard to add.
>
> There are viewport function in region, available in graphic and text
> mode. I can use it to limit the widget.

No need for another viewport, we have one in video/fb already.

>
>>>> For sizing two modes are useful: the minimum sizing that assigns the
>>>> size required to display all content and the maximum sizing that
>>>> expands the widget as much as possible. If width =3D 100% means that a=
ny
>>>> siblings are not displayed because the widget occupies exactly the
>>>> available space then a different notation would be useful for taking a
>>>> share of the available width.
>>>>
>>>
>>> Yep, I have plans for the min_width/min_height/max_width/max_height pro=
perty.
>>
>> That's probably not the thing I had in mind. Well, perhaps setting
>> max_width to 100% would do what width=3D* in HTML.
>
> Currently, if you don't set width/height property, it would assign
> minimum size automatically, =C2=A0width =3D 100% means it has the same wi=
dth
> as its parent, the child widget would reposition according to that.
>
>> I don't want to set the size of anything, ever. There still should be
>> a way to get borders into the layout.
>
> But layout ready has borders, just set the top_left/top/../bottom propert=
y.

OK, so please consider a one pixel border around a widget (it would be
nice if this was available without supplying a bitmap but you can
simulate it by creating a 1x1px bitmap in the widget foreground color
and supplying it to all of top_left/top/../bottom properties).

This layout sucks because there is no space around the border. If you
look at any newspaper, magazine, word processor, whatever has text
with borders you can see that the borders are used to separate
specific piece of text and there is always space on each side of the
border larger than the spacing of the font. The letters aren't glued
to the border because the border is used to separate two pieces of
text, not glue them together.


>
>> By stick to the border I mean the ugly situation when the element
>> content touches the border visually blending with it.
>
> My meaning of sticky is that the widget has a constant distance from
> one of the border, for example, -1, -1 means it's -1c -1c from the
> bottom right corner.
>
>>
>>> is impossible for x,y without setting the size.
>>
>> AFAIK it's still impossible to make a panel with the same distance
>> from each border of the screen without setting its size manually.
>>
>> All my attempts failed miserably.
>
> Doesn't the demo work ? The last panel only sets vmargin and hmargin,
> width and height is calculated automatically and it's in the bottom
> right corner.

I want the panel to be in all corners at once, with a uniform space
between the edge of the screen and the panel. I want the same mechanic
to be usable when I want non-uniform space such as when fitting the
panel to a background bitmap.

>
>>
>> The other problem is that the text is not shown for some reason in the
>> demo with Debian/Ubuntu/Gentoo and the blue squares are still shown in
>> text mode.
>
> The "title" property has renamed "text", and to remove the blue
> square, just change
>
> image =3D "/menu/ubunti.png,,blue"
>
> to
>
> image =3D "/menu/ubunti.png"
>
> as the previous one would create a rect if image can't be loaded.

How does it determine the size of the rect if the image is not loaded?
Shouldn't it be 0x0?

>
>>> For single row, set
>>> columns =3D 0
>>>
>>> For single column, set:
>>> columns =3D 1
>>>
>>
>> These look sensible except 0 meaning infinite is somewhat needlessly con=
fusing.
>>
>> What's "columns =3D 3" for other than showing a demo? Which could be
>> done in other ways, anyway.
>>
>> There are numerous bugs in the table layout already, and if you go
>> with tables there's going to be no end of them.
>>
>> The table has no colspan/rowspan which people will likely expect of tabl=
es.
>>
>> The last cell that has hmargin/vmargin is ignored by the table layout
>> to the point that it can overlap other cells.
>>
>> The cells in the last row are aligned differently than the above cells
>> because the number of cells considered for the table layout is not
>> divisible by the number of columns.
>>
>> hspace/vspace is ignored when the valign/halign is center.
>>
>> Last but not least tables which are a packing of elements modulo
>> number of columns are fundamentally broken way of rendering a set of
>> elements. A table is called for when you have elements that are sorted
>> into a two dimensional space of indices. Then you can find a
>> particular element by finding its row and column index. We don't have
>> that kind of data in Grub.
>>
>> It is completely feasible to have multiple one-dimensional lists side
>> by side or one below another.
>>
>> For example a row of bootloader icons and a row of tool icons. There
>> is no relationship between the elements in the two lists so there is
>> no problem with the lists scrolling independently. When a new
>> bootloader is added the tools are not affected.
>>
>> Similarly you can have a list of Debian kernels in one column and a
>> list of Gentoo kernels in another. Again they are independent of each
>> other. Adding a Debian kernel should not affect Gentoo kernels nor the
>> other way around so this is not a table.
>>
>> Even HTML does not have a mod N table. It has TR and TD. Managing a
>> mod N table in a sensible way is a nightmare. When you actually have a
>> table then you have to make sure you add a row at a time and pad with
>> empty cells to preserve the columns. When you have a one-dimensional
>> list adding to the middle of the list reflows all the later elements
>> so it is not obvious what was changed and where. Adding kernels to the
>> top as is customary reflows all elements in a mod N list so finding
>> any earlier kernel is difficult, it changes position all the time.
>
> In fact, if we combine the code for row and column handling, we have a
> generic solution for any columns =3D N, I don't see why a generic
> solution would be worse than a specific one, you can always falls back
> to single row or column with N =3D 0 or 1. If you want to make it more
> clear for users, I can add alias direction=3Dhorizontal for columns=3D0,
> and direction=3Dvertical for columns =3D 1.

Because the generic case creates only poor layouts and adds needless
complexity to the solution.

Thanks

Michal


