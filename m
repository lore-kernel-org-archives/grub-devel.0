Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NfWfX-0003Uo-Qc
	for mharc-grub-devel@gnu.org; Thu, 11 Feb 2010 05:53:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NfWfV-0003TU-2Q
	for grub-devel@gnu.org; Thu, 11 Feb 2010 05:53:09 -0500
Received: from [199.232.76.173] (port=38536 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NfWfU-0003T8-CS
	for grub-devel@gnu.org; Thu, 11 Feb 2010 05:53:08 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <hramrach@gmail.com>) id 1NfWfR-00071H-Rj
	for grub-devel@gnu.org; Thu, 11 Feb 2010 05:53:08 -0500
Received: from mail-fx0-f215.google.com ([209.85.220.215]:53953)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NfWfR-00071D-GN
	for grub-devel@gnu.org; Thu, 11 Feb 2010 05:53:05 -0500
Received: by fxm7 with SMTP id 7so1148380fxm.8
	for <grub-devel@gnu.org>; Thu, 11 Feb 2010 02:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=MwAaJcXvdL4uXlAUtKoaU7zXFpwj+L6XfWJPv9jML4g=;
	b=yDcXhb1WS6GJlfg7ema3n7FFAJ2YJxinOLADr4t9WGrF+WQEK8OJNbdQpdU54mkQRM
	SZJjN1Ho74yMRGBHTOwsLL/BI9GPNFU+ACDyuFBwZH8xU4WfwDbiYJQxp3xY7CsnIqx1
	RRII8zLDfrOcuCiLQPSwrgg/69x/cey9LAlWc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=TmFPHuv0TM933LwZYmi2FyGZi9Kwq+IXPtC8GfS9CBK0dkUlXsARrOXS61KohPFoUm
	lHllcVL+WbwvwO44Vpx3JFD8YuOo0HqrZs7vLAPBKaME53J90jsI3gCIj17qbnFgpNjD
	fqe1KWWWU+P+AAMhxV2SnSCE1RFYOfAoOogiI=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.193.139 with SMTP id j11mr186702hbi.127.1265885584309; 
	Thu, 11 Feb 2010 02:53:04 -0800 (PST)
In-Reply-To: <a5d587fb1002110219x13bff081td17c4e8ae9d0cb0a@mail.gmail.com>
References: <a5d587fb0908280103s1aa2dc21gf0f6363d3bbdec6d@mail.gmail.com> 
	<4B736F82.7010005@gmail.com>
	<a5d587fb1002110219x13bff081td17c4e8ae9d0cb0a@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Thu, 11 Feb 2010 11:52:44 +0100
X-Google-Sender-Auth: a49efd61eda1e7da
Message-ID: <a5d587fb1002110252r5478096qe48f230b6a6390b1@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] Framebuffer rotation patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 11 Feb 2010 10:53:09 -0000

On 11 February 2010 11:19, Michal Suchanek <hramrach@centrum.cz> wrote:
> 2010/2/11 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>> Michal Suchanek wrote:
>>> Hello
>>>
>>> Sending a preliminary framebuffer rotation patch.
>>>
>>> You can use videotest to see 4 tiles rotated from the same bitmap data.
>>>
>>>
>> +char leaf_data[] =3D { 0x00, 0x0f, 0xe0, 0x00,
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
0x00, 0x7f, 0xfc, 0x00,
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
0x01, 0xff, 0xff, 0x00,
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
0x03, 0xff, 0xff, 0x80,
>> This is a blob. Could it be generated automatically at build time?
>
> How less of a blob it would be if it was included as a bitmap?
>
> This is just a shape used for the video tests.
>
> There are some X tools for working with bitmaps/pixmaps which could
> generate this from a viewable file but they are usually not available
> on Windows and other non-X platforms AFAIK.
>
>> +
>> + =C2=A0sans =3D grub_font_get ("Helvetica Bold 14");
>> Please use free font rather than Helvetica
>
> I am pretty sure I did not choose the fonts, they must have been there
> before I started with modifications to the tests.
>
>> Could you split addition of videotests from the rest of the patch?
>> - =C2=A0 =C2=A0unsigned int x;
>> - =C2=A0 =C2=A0unsigned int y;
>> - =C2=A0 =C2=A0unsigned int width;
>> - =C2=A0 =C2=A0unsigned int height;
>> + =C2=A0 =C2=A0int x;
>> + =C2=A0 =C2=A0int y;
>> + =C2=A0 =C2=A0int width;
>> + =C2=A0 =C2=A0int height;
>> Why do you need negative values?
>
> I don't need the negative values everywhere but this change was to
> align the typing so that casts are not required.
>
>> +/* Supported operations are simple and easy to understand.
>> + * MIRROR =C2=A0| =C2=A0swap image across (around) the vertical axis
>> + * FLIP =C2=A0 =C2=A0- =C2=A0swap image across the horizontal axis - up=
side down
>> + * SWAP =C2=A0 =C2=A0/ =C2=A0swap image across the x=3Dy axis - swap th=
e x and y coordinates
>> It's just a D_8 group. Could you add a comment to functions what they do
>> in group theoretical sense? It would make the code easier to follow and
>
> Obviously it is a group, any set of transforms closed on composition is.
>
> And according to Wikipedia it's actually called D4.
>
>> compute transformations for mathematicians. Perhaps another
>> representation of D_8 would result in more efficient code?
>
> If you have clearer explanation or more efficient code please share.
>

Let me elaborate a bit more on this one.

The provided explanation should make it possible for anybody who
understands plain English to also understand the operations used and
how they interact should they know group theory in English, any other
language, or not at all.

I guess mentioning the English mathematical terms where applicable and
where I can figure them out should not that much of a problem, as well
as checking that the transform functions are sufficiently described.

Still the fact that is used (and explained) is that the operations I,
- and / generate the group and in addition you can get all members of
the group if you compose a subset of these generators in a fixed order
which is trivially true for comutative groups but not so for a
non-comutative group such as this one.

Thanks

Michal


