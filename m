Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ms0dZ-0008F2-7J
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 16:46:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ms0dW-0008AS-Eg
	for grub-devel@gnu.org; Sun, 27 Sep 2009 16:46:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ms0dR-00085P-D5
	for grub-devel@gnu.org; Sun, 27 Sep 2009 16:46:25 -0400
Received: from [199.232.76.173] (port=55590 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ms0dR-00084w-6U
	for grub-devel@gnu.org; Sun, 27 Sep 2009 16:46:21 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:52854)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Ms0dQ-0007JV-Eb
	for grub-devel@gnu.org; Sun, 27 Sep 2009 16:46:21 -0400
Received: by fxm1 with SMTP id 1so3175796fxm.31
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 13:46:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=2gsKpF9HqGBTaUedekQXD2flyvcCbGiYLxYNY+6Xe6k=;
	b=EIjQzo0wT1Y57Csk5ejQSCDnXvUFB0xaPtp9o8IKxwYVPRmS5VN/lFulays7dIOQio
	zjmBJn15kzf7bXBmQl5kOMEHicOgyZzv0+2E6oSQQX+lBN8rhy7XANcdfqdGLAJFcwMj
	zdZltN0+D4zGntZj5cAMUknBkatFMsAJXS29o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=Bsostjy95Z9kplztQtV5diXRl0ThcyzQqJZQojNxTBkuEZ8cYwLO8lulNubHmKIVwz
	rrco859/tK8+5m2pHVAr2SoPYYC9/XNRzft59VsrU6mLbarzsDDxNXnk3Q5RLqVDVG9/
	EzOMXX26fsqME8N5NFTsAF7xcaTNvr8dKv07o=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.231.19 with SMTP id d19mr2800350fgh.48.1254084379132; Sun, 
	27 Sep 2009 13:46:19 -0700 (PDT)
In-Reply-To: <ca0f59980909271133p633a34d7s2d4c92a86390291f@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980909250212o198b66aeo519690e0a4ff9471@mail.gmail.com>
	<a5d587fb0909250246k26d32f47kb6b13e4a15016cb@mail.gmail.com>
	<ca0f59980909250302v5b8064f9jf05e2b31ed3d8dcd@mail.gmail.com>
	<a5d587fb0909250313l7619ade4u1ffe73c0a145779a@mail.gmail.com>
	<ca0f59980909250319j48350caahc7f509ab25e4eaa1@mail.gmail.com>
	<a5d587fb0909250337m54bcc6qe42bee4962ce8d65@mail.gmail.com>
	<ca0f59980909250845u3e524b2ekcc54bb6d2cd51cba@mail.gmail.com>
	<a5d587fb0909270912u43e4882bpd05250fd93ff7ca0@mail.gmail.com>
	<ca0f59980909271133p633a34d7s2d4c92a86390291f@mail.gmail.com>
Date: Sun, 27 Sep 2009 22:46:18 +0200
X-Google-Sender-Auth: e4a8087310ce2fd3
Message-ID: <a5d587fb0909271346r776d59a3xcbb2ecabf4069b7f@mail.gmail.com>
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
X-List-Received-Date: Sun, 27 Sep 2009 20:46:27 -0000

Hello

2009/9/27 Bean <bean123ch@gmail.com>:
> On Mon, Sep 28, 2009 at 12:12 AM, Michal Suchanek <hramrach@centrum.cz> w=
rote:
>>> Add new number format to specify size for both graphic and text mode:
>>>
>>> space =3D 10/0
>>
>> I would prefer if the spacing would not need to be specified
>> separately for text mode and graphics mode.
>>
>> I hope I can get to creating some layout mockups so that we can see if
>> that is feasible.
>>
>
> Hi,
>
> You can still use character unit as:
>
> space =3D 1
>
> But the problem is that minimum value is 1. In text mode, 1 character
> size is significant. We don't want to spend valuable space for

We do. It improves readability.

> parameters like vspace and hspace. But in graphic mode, we can afford
> some pixel on spacing.

Does that mean that now the units are characters in text mode and
pixels in graphics when specified separately?

Also when the vspace is set to 1 instead of 5/0 the text does not fit
into the panel but is still drawn. The widgets should really use
viewport for drawing to avoid these overflows. Unfortunately, this is
probably not available in text mode but it should not be hard to add.


>
>>>
>>> 10 pixel in graphic text, 0 in text mode
>>>
>>> New layout manger, it support the following parameters:
>>>
>>> columns
>>> valign
>>> halign
>>> width
>>> height
>>> vspace
>>> hspace
>>> vmargin
>>> hmargin
>>>
>>> width/height is the size of widget, if it's not set, the size is
>>> calculated automatically using the size of child widgets
>>
>> For sizing two modes are useful: the minimum sizing that assigns the
>> size required to display all content and the maximum sizing that
>> expands the widget as much as possible. If width =3D 100% means that any
>> siblings are not displayed because the widget occupies exactly the
>> available space then a different notation would be useful for taking a
>> share of the available width.
>>
>
> Yep, I have plans for the min_width/min_height/max_width/max_height prope=
rty.

That's probably not the thing I had in mind. Well, perhaps setting
max_width to 100% would do what width=3D* in HTML.

>
>>>
>>> vmargin, hmargin is the distance between horizontal and vertical
>>> border, positive value is from left/top, while negative value is from
>>> right/bottom, for example:
>>>
>>> panel
>>> {
>>> =C2=A0vmargin =3D -0
>>> =C2=A0hmargin =3D -0
>>> }
>>>
>>> places the panel in the bottom right corner.
>>
>> How does this resolve the problem of setting the top, left, bottom and
>> right margin without knowing the size (width, height) of the panel?
>>
>> I know that when panel is drawn the size is known but the size might
>> not be known when the configuration is written (different screen sizes
>> or label lengths). Setting the size (width, height) might be
>> appropriate in some cases but in most it should be calculated
>> automatically so that the layout fits in the available space.
>>
>
> It'd work as expected, you can see it by setting the width/height of
> the last panel to 28%/28%, it'd still stick to the border. The program
> do this in two steps, first the size, then the position, it allows to
> the widget to change the size before position is calculated.

I don't want to set the size of anything, ever. There still should be
a way to get borders into the layout.
>
>> I might want a bit of space (like 0.5 em or 0.5c) around a label so
>> that the label text is not sticking to the border as it was in the
>> last demo.
>
> You can do this with vspace/hspace. The last panel looks compact as it
> does specify width/height so that the minimum required size is used.
>
>>
>> If I have a background picture over which I want to draw the menu and
>> it has a designated area for this I can either measure the menu
>> position as x,y,width, height or as top, left, bottom, right. The
>> latter has the advantage that if I decide to allow scaling the picture
>> I can measure the margin in % and the rounding error for each border
>> is the same. For x,y,width,height the rounding error of the bottom
>> corner is twice as large.
>>
>> In the general case I would want to avoid the menu sticking to the
>> border of the screen which again calls for a margin.
>>
>
> Actually, when vmargin and hmargin is positive number, it's exactly
> the same as x,y, but it also allows to stick to other borders, which

By stick to the border I mean the ugly situation when the element
content touches the border visually blending with it.

> is impossible for x,y without setting the size.

AFAIK it's still impossible to make a panel with the same distance
from each border of the screen without setting its size manually.

All my attempts failed miserably.

The other problem is that the text is not shown for some reason in the
demo with Debian/Ubuntu/Gentoo and the blue squares are still shown in
text mode.

>
>>>
>>> Here is a sample config file that shows different valign/halign
>>> combination, the image file is inside the previous menu.zip.
>>>
>>> screen
>>> {
>>> =C2=A0halign =3D "center"
>>> =C2=A0valign =3D "center"
>>> =C2=A0columns =3D 3
>>
>> This is not nice because when you add a new panel it wraps to the next
>> row. For most uses grouping panels in a single direction seems more
>> useful. When they have some logical order that order is preserved when
>> a new panel is added.
>>
>
> For single row, set
> columns =3D 0
>
> For single column, set:
> columns =3D 1
>

These look sensible except 0 meaning infinite is somewhat needlessly confus=
ing.

What's "columns =3D 3" for other than showing a demo? Which could be
done in other ways, anyway.

There are numerous bugs in the table layout already, and if you go
with tables there's going to be no end of them.

The table has no colspan/rowspan which people will likely expect of tables.

The last cell that has hmargin/vmargin is ignored by the table layout
to the point that it can overlap other cells.

The cells in the last row are aligned differently than the above cells
because the number of cells considered for the table layout is not
divisible by the number of columns.

hspace/vspace is ignored when the valign/halign is center.

Last but not least tables which are a packing of elements modulo
number of columns are fundamentally broken way of rendering a set of
elements. A table is called for when you have elements that are sorted
into a two dimensional space of indices. Then you can find a
particular element by finding its row and column index. We don't have
that kind of data in Grub.

It is completely feasible to have multiple one-dimensional lists side
by side or one below another.

For example a row of bootloader icons and a row of tool icons. There
is no relationship between the elements in the two lists so there is
no problem with the lists scrolling independently. When a new
bootloader is added the tools are not affected.

Similarly you can have a list of Debian kernels in one column and a
list of Gentoo kernels in another. Again they are independent of each
other. Adding a Debian kernel should not affect Gentoo kernels nor the
other way around so this is not a table.

Even HTML does not have a mod N table. It has TR and TD. Managing a
mod N table in a sensible way is a nightmare. When you actually have a
table then you have to make sure you add a row at a time and pad with
empty cells to preserve the columns. When you have a one-dimensional
list adding to the middle of the list reflows all the later elements
so it is not obvious what was changed and where. Adding kernels to the
top as is customary reflows all elements in a mod N list so finding
any earlier kernel is difficult, it changes position all the time.

Thanks

Michal


