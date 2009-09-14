Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mn8If-0006MD-G7
	for mharc-grub-devel@gnu.org; Mon, 14 Sep 2009 05:56:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mn8Ib-0006Lr-W1
	for grub-devel@gnu.org; Mon, 14 Sep 2009 05:56:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mn8Ia-0006Ku-42
	for grub-devel@gnu.org; Mon, 14 Sep 2009 05:56:40 -0400
Received: from [199.232.76.173] (port=36408 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mn8IZ-0006Kq-Pz
	for grub-devel@gnu.org; Mon, 14 Sep 2009 05:56:39 -0400
Received: from fg-out-1718.google.com ([72.14.220.159]:64433)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mn8IZ-0004cK-9l
	for grub-devel@gnu.org; Mon, 14 Sep 2009 05:56:39 -0400
Received: by fg-out-1718.google.com with SMTP id 22so801868fge.12
	for <grub-devel@gnu.org>; Mon, 14 Sep 2009 02:56:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=GcEafZMGQGypnXE0wJt2CLsOoUSaWREbhpFew8LDRdI=;
	b=Z2soUa8p0lM9ZxwzUd5gUtsoo4ukoiSkHkbdF5RVXZHNPAYyCfP3SkCmmA3eW1kY0D
	PR9i3o9Utre9etm9oX5LRsWMJXLAAX1DQRCnbzUDI0f51VJYYnP0k8hwtLctDkXbBYYg
	/c6pOIA5Gv6OkqALOCOmY4gmWOv8bY9bLPVvo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=B7fiOSIs7NjX63RYbSetqznbKKnwwndg7UFeioawLbFk+y6BVOk9Vn/v2qk+T6FrJ5
	l9aQPBD/YQ15P0bxSoMFAfPyveEkbxSpR+xAf+0VHkt71Cibgyp9/G4VN4qhYswJerB3
	UB/NE/C4Frk9Levw+tQFXa8/KEM72UfV6Wfh0=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.222.15 with SMTP id u15mr4774700fgg.33.1252922197979; Mon, 
	14 Sep 2009 02:56:37 -0700 (PDT)
In-Reply-To: <ca0f59980909132116h54f50a68m8260debbddf19f5f@mail.gmail.com>
References: <ca0f59980909070310x697701d0y5e3de7d5dd8783c8@mail.gmail.com>
	<a5d587fb0909090353h5c2d059h42e66ab1efc0e86a@mail.gmail.com>
	<ca0f59980909090853h428af969u5a94f772fcf1ce95@mail.gmail.com>
	<a5d587fb0909091738u662d16a1p955b8b3942dfb962@mail.gmail.com>
	<ca0f59980909092314p32a2fc77ifd1949a9768db931@mail.gmail.com>
	<a5d587fb0909100026r4d7d3071l7ab276ec61448788@mail.gmail.com>
	<ca0f59980909100141u2cedcf09m5e12b53d0c6932be@mail.gmail.com>
	<a5d587fb0909100449t56f12188mabe9f911ca08da8a@mail.gmail.com>
	<a5d587fb0909130426j5e8b9d1bh64112f9a307fdde1@mail.gmail.com>
	<ca0f59980909132116h54f50a68m8260debbddf19f5f@mail.gmail.com>
Date: Mon, 14 Sep 2009 11:56:37 +0200
X-Google-Sender-Auth: ebda2e59e0e2d128
Message-ID: <a5d587fb0909140256q504138dby72ce4ba4e4621dda@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Mon, 14 Sep 2009 09:56:42 -0000

2009/9/14 Bean <bean123ch@gmail.com>:
>Hi,
>
>Thanks a lot for your advice, most of them looks good, although some
>details may need adjustment.

Thank you for working on the new menu system.

Of course, this discussion is here to select the best ways to
implement the menu we can think of and refine them so that we can save
work on (re-)implementation and maintenance.

>
> About edit boxes, I'd prefer to use a command like popup to open a new
> window, perhaps something like:
>
> popup "+ term { class=3Dgfxterm }"
>
> Then we can bind it to specific keys using onkey event:
>
> +onkey
> {
> =C2=A0key =3D "e"
> =C2=A0command =3D "popup \"+ edit { class=3Dedit_box text=3D\\\"$CURITEM\=
\\" }\""
> }

I thought that the editbox should be able to actually edit something
but currently it is not so, it loads a list of commands from the item
and either the list is executed (possibly after modifications) or it
is thrown away so this would probably work.

But it is still somewhat problematic because this does not tie the
edit the the particular label which is going to be edited.

If the label was special in some way (ie linux kernel versus other
kernel) and it was somehow reflected in its properties (which is easy
because linux kernels are done with 10_linux in grub.d while others
are done elsewhere) or it was the single user variant this information
is lost now. What I have in mind here is that people might want the
edit dialog for a red menu item to have red border or something like
that.

This also makes password protection somewhat hard to hook in. If
editing the item is password protected and this key is bound globally
then this seems to bypass the password unless special measures are
taken.

Also there is not only "edit action" but also "execute action" key
binding that applies to labels with an action. This should be also
globally(?) customizable,but possibly password protected.

It's not like the "onkey" handler cannot check the password protection
properties but it's more natural (and probably easier to understand in
the code) if this is handled in the component itself.

>
> + onkey
> {
> =C2=A0key =3D "c"
> =C2=A0command =3D "popup \"+ term { class=3Dterm_box }\""
> }

This is fine, it opens a terminal which is just a new toplevel window.
I would prefer the keyword was "show" instead of "popup" because it
should hide the current window and show the one specified instead.
Popup typically refers to a small additional window in windowing
systems (and we don't really need a windowing system, only
single-window system should be fine).

The other thing with onkey is that if you want to make the key known
you have to replicate the information somewhere in a label.
It might be better to have an element that reacts to a hotkey and also
displays it.

ie

+ label {
 text =3D Help
 hotkey =3D F1,h
 action {
  show {

<message box with text generated in grub.d scripts>
}}}

or if this is easier

+ hotkey {
 key =3D F1,h
 + label {
  text =3D Help
....

# problematic keys
key =3D space,comma

I wonder if writing the whole element structure in the show command
directly is the best approach. Perhaps the show commnad should only
accept a class name and try to find a previously defined toplevel (not
inside other element) panel with that class or perhaps there should be
some other naming that would make it possible to define and recall
windows.

Thanks

Michal


