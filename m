Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MwIAA-00036j-Rv
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2009 12:17:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MwIA8-00033y-WC
	for grub-devel@gnu.org; Fri, 09 Oct 2009 12:17:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MwIA4-0002wj-60
	for grub-devel@gnu.org; Fri, 09 Oct 2009 12:17:48 -0400
Received: from [199.232.76.173] (port=49484 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MwIA3-0002wV-Nn
	for grub-devel@gnu.org; Fri, 09 Oct 2009 12:17:43 -0400
Received: from mail-pz0-f192.google.com ([209.85.222.192]:55289)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MwIA3-0000yy-A7
	for grub-devel@gnu.org; Fri, 09 Oct 2009 12:17:43 -0400
Received: by pzk30 with SMTP id 30so3099939pzk.24
	for <grub-devel@gnu.org>; Fri, 09 Oct 2009 09:17:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=a3vnvvhNYn4OFLBGRWDsnexmfKlJFw+GsNmFhlF5GXM=;
	b=H6orqV4VeLNDJdiDsu8v4FgSyNKTDGLgdwpH0EfToG5oh3LiPWs4dJ9fo8C0fVwEmv
	0PzQYAYv2CPLE9AN+idgqOt5RnQY/CRm+DFNRc8e7ktW3j6wq+WBNppLupX3LoG6QVyw
	rWEGHMf2oTK8nEVyiLH5D7onMtypdjCvgtwYg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=N3DDEHvURHMKdG/k7Q4H5BI+VGQgyf5+Mr42whEBkoDSPgvId4hoh3S6WF6+vzwBBK
	sboZQw2YGAaa3KPXXqW9leEbJsHQXpF5dmB7ieKhodsnmFWbXoIkBGlHGSZaeO3XBjwB
	o/x7mU5AYYxMZVbmJSQOcYtmr5th9I+mm5/i8=
MIME-Version: 1.0
Received: by 10.140.161.3 with SMTP id j3mr268134rve.27.1255105062457; Fri, 09 
	Oct 2009 09:17:42 -0700 (PDT)
In-Reply-To: <a5d587fb0910090857n3c3fe936jb83d2b4549896c3b@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0910080426x767345cdtdc4d6ec37e0a9ae9@mail.gmail.com>
	<ca0f59980910080626o30578ba8v319344963107dbfb@mail.gmail.com>
	<a5d587fb0910081434s17144c62p258e1aa5cb1b06ee@mail.gmail.com>
	<ca0f59980910082045y5d955d28j7b0088bc23b119a1@mail.gmail.com>
	<a5d587fb0910090452s436070bamae9da3f8afdbcf3b@mail.gmail.com>
	<ca0f59980910090548o16dd337cjf6b50212fa1e36e@mail.gmail.com>
	<a5d587fb0910090720p51839490j69145593a02e55d2@mail.gmail.com>
	<ca0f59980910090754n5dee715cxc6fa90c483ce49bb@mail.gmail.com>
	<a5d587fb0910090857n3c3fe936jb83d2b4549896c3b@mail.gmail.com>
Date: Sat, 10 Oct 2009 00:17:42 +0800
Message-ID: <ca0f59980910090917l5ad9ddeey23184d4f1f2ecb12@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Fri, 09 Oct 2009 16:17:49 -0000

On Fri, Oct 9, 2009 at 11:57 PM, Michal Suchanek <hramrach@centrum.cz> wrot=
e:
> I am suggesting an interface that allows style commands like
>
> style {
>
> (class=3D=3Dbutton).(text=3D=3DOK) { <style> }
>
> (class=3D=3Ddialog).<nothing here>.(class=3Dbutton) { <style> }
>
> (class=3D=3Dbuttonbar) { direction =3D right_to_left }
>
> (class=3D=3Dbutton) {
> =A0border_top =3D button_top
> =A0border_left =3D button_left
> =A0...
> }
>
> }
>
> for
>
> panel { class =3D dialog ; direction =3D top_to_bottom
> =A0panel {
> =A0 scroll =3D auto
> =A0 =A0text { Blah blah blah... }
> =A0}
> =A0panel { class =3D buttonbar ;
> =A0panel { class =3D button ; img { check.png } ;text { OK } ; command =
=3D
> <something> }
> =A0panel { class =3D button ; img { cross.png } ;text { Cancel } ;
> command =3D <something>}
> =A0}
> }
>
> The exact syntax and semantic of the selectors it to be defined.
>
> They may be imperative commands that are applied immediately to all
> widgets currently in existence or they may be stored in a style
> database that widgets consult each time they are drawn or some
> combination of the above (for example the style commands affect a
> style database in order of appearance but do not affect widgets
> directly).
>
> I guess the styles that appear in the main config (grub.cfg or loaded
> by loadcfg) should be added together so that scripts that generate
> different parts of the file can add style bits for their widgets.
>
> loadstyle command should reset all widget style properties to default
> (either widget default or the state after loading config) and then
> interpret the content of the file as if it was enclosed in style {}.
>
> When loadstyle is repeated the widgets should be reset again so that
> previous style cannot affect the newly loaded style.

Hi,

Perhaps it can be written like this:

class {
  button.text_OK { <style>}
  dialog.*button { <style> }
  buttonbar { direction =3D right_to_left }
  button {  border_top =3D button_top  border_left =3D button_left }
}

panel { class =3D dialog ; direction =3D top_to_bottom
  panel {
   scroll =3D auto
    text { Blah blah blah... }
  }
  panel { class =3D buttonbar ;
  panel { class =3D button ; img { check.png } ;text { class=3Dtext_OK } ;
command =3D<something> }
  panel { class =3D button ; img { cross.png } ;text { class=3Dtext_Cancel
} ; command =3D <something>}
  }
 }

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


