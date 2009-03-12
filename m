Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lhgby-0002sc-35
	for mharc-grub-devel@gnu.org; Thu, 12 Mar 2009 04:49:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lhgbv-0002py-Bu
	for grub-devel@gnu.org; Thu, 12 Mar 2009 04:49:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lhgbt-0002p0-WC
	for grub-devel@gnu.org; Thu, 12 Mar 2009 04:49:50 -0400
Received: from [199.232.76.173] (port=55986 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lhgbt-0002or-T8
	for grub-devel@gnu.org; Thu, 12 Mar 2009 04:49:49 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:42477)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <deepak.vankadaru@gmail.com>) id 1Lhgbs-0007cU-NQ
	for grub-devel@gnu.org; Thu, 12 Mar 2009 04:49:49 -0400
Received: by ti-out-0910.google.com with SMTP id j3so214175tid.10
	for <grub-devel@gnu.org>; Thu, 12 Mar 2009 01:49:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=1bRd4Ooi910JcOb/OUuUxRwU3jQxhaICqsKxQm4yfyU=;
	b=bfYnE1m1VRlWjgEMcLp3iHJltHuARrYrdSKsao4FcnkA6R/A5MsKPy5YrH+4S/b4zC
	HTJLcK5QO4huZbYwWAU69cfONp39sD5naNukVV/drJSWydcTFXoRVkobgeBoLCZa2vD+
	rCiIM1pEfDi+zwOcrso82bcKsB8znesz7L3Lw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=wbEFHKK2Z+wba4m61IOIarqvu9GuuarW2yeJ+jsVHOtldO4R3xETicNrpYwYNOysLc
	VI2xvwNY6SN1KFHX9blHCXglXmGSEB4G+UMcRP2eIX+x9KPt5Pl/H1BtJ5BTlLvTER8g
	tgP1R+izeSsuer0DTnlB3vPyEKlSEb642GgcQ=
MIME-Version: 1.0
Received: by 10.110.37.3 with SMTP id k3mr11072723tik.16.1236847784515; Thu, 
	12 Mar 2009 01:49:44 -0700 (PDT)
In-Reply-To: <affa79920808220526w8727609x7d5a5e2d62fe431b@mail.gmail.com>
References: <affa79920808171058s2eee060cub12928ea33b50d82@mail.gmail.com>
	<affa79920808172222j1dd7565bmdcdec43e988e723e@mail.gmail.com>
	<affa79920808220526w8727609x7d5a5e2d62fe431b@mail.gmail.com>
Date: Thu, 12 Mar 2009 14:19:44 +0530
Message-ID: <affa79920903120149i381f13a6m3131283e0f9b2506@mail.gmail.com>
From: Deepak Vankadaru <deepak.vankadaru@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0016e64f80b4d65b640464e81091
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: precision formatting in grub_printf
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
X-List-Received-Date: Thu, 12 Mar 2009 08:49:51 -0000

--0016e64f80b4d65b640464e81091
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi

I have completed the copyright assignment procedure. Just a reminder.

Thanks
Deepak

On Fri, Aug 22, 2008 at 5:56 PM, Deepak Vankadaru <
deepak.vankadaru@gmail.com> wrote:

> Hi,
>
> Does this patch look okay? Or do I need to give any more information?
>
> By the way, this is my first patch submission to GNU :)
>
> Thanks
> Deepak
>
>
> On Mon, Aug 18, 2008 at 10:52 AM, Deepak Vankadaru <
> deepak.vankadaru@gmail.com> wrote:
>
>> Attached the same in unified diff format.
>>
>> This is listed in known bugs (http://grub.enbug.org/KnownBugs)
>>
>>
>> On Sun, Aug 17, 2008 at 11:28 PM, Deepak Vankadaru <
>> deepak.vankadaru@gmail.com> wrote:
>>
>>> Hi
>>>
>>> I have implemented precision formatting support in grub_printf. Following
>>> is the diff (of kern/misc.c)
>>>
>>> Thanks
>>> Deepak
>>>
>>> ###############start of diff
>>> *** kern/misc.c    2008-08-18 04:46:36.000000000 +0530
>>> --- /home/deepakv/orig/grub2-1.96+20080724/kern/misc.c    2008-06-16
>>> 06:12:48.000000000 +0530
>>> ***************
>>> *** 565,572 ****
>>>         *p++ = (d > 9) ? d + 'a' - 10 : d + '0';
>>>       }
>>>     while (n /= base);
>>> -   if ( p == str)
>>> -     *p++ = '0';
>>>     *p = 0;
>>>
>>>     grub_reverse (str);
>>> --- 565,570 ----
>>> ***************
>>> *** 682,693 ****
>>>       write_char (*s++);
>>>       }
>>>
>>> -   void write_str_limit (const char *s, int count)
>>> -     {
>>> -       while (*s && count--)
>>> -     write_char (*s++);
>>> -     }
>>> -
>>>     void write_fill (const char ch, int n)
>>>       {
>>>         int i;
>>> --- 680,685 ----
>>> ***************
>>> *** 704,711 ****
>>>         char tmp[32];
>>>         char *p;
>>>         unsigned int format1 = 0;
>>> !       unsigned int format2 = 1;
>>> !       grub_bool_t format2_default = TRUE;
>>>         char zerofill = ' ';
>>>         int rightfill = 0;
>>>         int n;
>>> --- 696,702 ----
>>>         char tmp[32];
>>>         char *p;
>>>         unsigned int format1 = 0;
>>> !       unsigned int format2 = 3;
>>>         char zerofill = ' ';
>>>         int rightfill = 0;
>>>         int n;
>>> ***************
>>> *** 723,737 ****
>>>         while (*p && grub_isdigit (*p))
>>>           p++;
>>>
>>> !       if (p > fmt || *p == '.')
>>>           {
>>>             char s[p - fmt + 1];
>>>             grub_strncpy (s, fmt, p - fmt);
>>>             s[p - fmt] = 0;
>>>             if (s[0] == '0')
>>>           zerofill = '0';
>>> !           if (p - fmt)
>>> !             format1 = grub_strtoul (s, 0, 10);
>>>             fmt = p;
>>>             if (*p && *p == '.')
>>>           {
>>> --- 714,727 ----
>>>         while (*p && grub_isdigit (*p))
>>>           p++;
>>>
>>> !       if (p > fmt)
>>>           {
>>>             char s[p - fmt + 1];
>>>             grub_strncpy (s, fmt, p - fmt);
>>>             s[p - fmt] = 0;
>>>             if (s[0] == '0')
>>>           zerofill = '0';
>>> !           format1 = grub_strtoul (s, 0, 10);
>>>             fmt = p;
>>>             if (*p && *p == '.')
>>>           {
>>> ***************
>>> *** 747,755 ****
>>>                 format2 = grub_strtoul (fstr, 0, 10);
>>>                 fmt = p;
>>>               }
>>> -           else
>>> -             format2 = 0;
>>> -           format2_default = FALSE;
>>>           }
>>>           }
>>>
>>> --- 737,742 ----
>>> ***************
>>> *** 790,806 ****
>>>               n = va_arg (args, int);
>>>             grub_itoa (tmp, c, n);
>>>           }
>>> !           if ( format2 == 0 && grub_strcmp (tmp, "0") == 0)
>>> !         break;
>>> !           if ( grub_strlen (tmp) > format2)
>>> !             format2 = grub_strlen (tmp);
>>> !           if (! rightfill && format2 < format1)
>>> !         write_fill (zerofill, format1 - format2);
>>> !           if ( grub_strlen (tmp) < format2)
>>> !         write_fill ('0', format2 - grub_strlen (tmp));
>>>             write_str (tmp);
>>> !           if (rightfill && format2 < format1)
>>> !         write_fill (zerofill, format1 - format2);
>>>             break;
>>>
>>>           case 'c':
>>> --- 777,787 ----
>>>               n = va_arg (args, int);
>>>             grub_itoa (tmp, c, n);
>>>           }
>>> !           if (! rightfill && grub_strlen (tmp) < format1)
>>> !         write_fill (zerofill, format1 - grub_strlen (tmp));
>>>             write_str (tmp);
>>> !           if (rightfill && grub_strlen (tmp) < format1)
>>> !         write_fill (zerofill, format1 - grub_strlen (tmp));
>>>             break;
>>>
>>>           case 'c':
>>> ***************
>>> *** 862,895 ****
>>>             p = va_arg (args, char *);
>>>             if (p)
>>>           {
>>> !           if ( format2_default )
>>> !             {
>>> !               if (!rightfill && grub_strlen (p) < format1)
>>> !                 write_fill (' ', format1 - grub_strlen (p));
>>>
>>> !               write_str (p);
>>>
>>> !               if (rightfill && grub_strlen (p) < format1)
>>> !                 write_fill (' ', format1 - grub_strlen (p));
>>> !             }
>>> !             else
>>> !             {
>>> !               if (!rightfill && format2 < format1)
>>> !                 write_fill (' ', format1 - format2);
>>> !
>>> !               if ( grub_strlen (p) < format2)
>>> !                 {
>>> !                   if ( format2 <= format1)
>>> !                     write_fill (' ', format2 - grub_strlen (p));
>>> !                   else
>>> !                     write_fill (' ', format1 - grub_strlen (p));
>>> !                 }
>>> !
>>> !               write_str_limit (p, format2);
>>> !
>>> !               if (rightfill && format2 < format1)
>>> !                 write_fill (' ', format1 - format2);
>>> !             }
>>>           }
>>>             else
>>>           write_str ("(null)");
>>> --- 843,855 ----
>>>             p = va_arg (args, char *);
>>>             if (p)
>>>           {
>>> !           if (!rightfill && grub_strlen (p) < format1)
>>> !             write_fill (zerofill, format1 - grub_strlen (p));
>>>
>>> !           write_str (p);
>>>
>>> !           if (rightfill && grub_strlen (p) < format1)
>>> !             write_fill (zerofill, format1 - grub_strlen (p));
>>>           }
>>>             else
>>>           write_str ("(null)");
>>>
>>> ###############end of diff
>>>
>>> ######start of test case
>>> int main()
>>> {
>>>     typedef int (*printf_ptr)(char const *str, ...);
>>>     printf_ptr p;
>>>     if(getenv("GRUB_PRINTF"))
>>>     {
>>>         printf("using grub_printf\n");
>>>         p = grub_printf;
>>>     }
>>>     else
>>>     {
>>>         printf("using printf\n");
>>>         p = printf;
>>>     }
>>>     p("##%4.2d##\n",1);
>>>     p("##%4.2d##\n",12);
>>>     p("##%4.2d##\n",123);
>>>     p("##%4.2d##\n",1234);
>>>     p("##%4.2d##\n",12345);
>>>     p("##%3.3d##\n",12);
>>>     p("##%3.3d##\n",123);
>>>     p("##%3.3d##\n",1234);
>>>     p("##%2.4d##\n",12345);
>>>     p("##%2.4d##\n",1234);
>>>     p("##%2.4d##\n",123);
>>>     p("##%2.4d##\n",12);
>>>     p("##%2.4d##\n",1);
>>>     p("##%.0d##\n",0);
>>>     p("##%.0d##\n",1);
>>>     p("##%4.2s##\n","1");
>>>     p("##%4.2s##\n","12");
>>>     p("##%4.2s##\n","123");
>>>     p("##%4.2s##\n","1234");
>>>     p("##%4.2s##\n","12345");
>>>     p("##%3.3s##\n","12");
>>>     p("##%3.3s##\n","123");
>>>     p("##%3.3s##\n","1234");
>>>     p("##%2.4s##\n","12345");
>>>     p("##%2.4s##\n","1234");
>>>     p("##%2.4s##\n","123");
>>>     p("##%2.4s##\n","12");
>>>     p("##%2.4s##\n","1");
>>>     return 0;
>>> }
>>>
>>
>>
>

--0016e64f80b4d65b640464e81091
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi<br><br>I have completed the copyright assignment procedure. Just a remin=
der.<br><br>Thanks<br>Deepak<br><br><div class=3D"gmail_quote">On Fri, Aug =
22, 2008 at 5:56 PM, Deepak Vankadaru <span dir=3D"ltr">&lt;<a href=3D"mail=
to:deepak.vankadaru@gmail.com">deepak.vankadaru@gmail.com</a>&gt;</span> wr=
ote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div dir=3D"ltr">=
Hi,<br><br>Does this patch look okay? Or do I need to give any more informa=
tion?<br>
<br>By the way, this is my first patch submission to GNU :)<br><br>Thanks<b=
r><font color=3D"#888888">Deepak</font><div><div></div><div class=3D"h5"><b=
r><br><div class=3D"gmail_quote">On Mon, Aug 18, 2008 at 10:52 AM, Deepak V=
ankadaru <span dir=3D"ltr">&lt;<a href=3D"mailto:deepak.vankadaru@gmail.com=
" target=3D"_blank">deepak.vankadaru@gmail.com</a>&gt;</span> wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div dir=3D"ltr">=
Attached the same in unified diff format.<br><br>This is listed in known bu=
gs (<a href=3D"http://grub.enbug.org/KnownBugs" target=3D"_blank">http://gr=
ub.enbug.org/KnownBugs</a>)<div>

<div></div><div><br><br><div class=3D"gmail_quote">On Sun, Aug 17, 2008 at =
11:28 PM, Deepak Vankadaru <span dir=3D"ltr">&lt;<a href=3D"mailto:deepak.v=
ankadaru@gmail.com" target=3D"_blank">deepak.vankadaru@gmail.com</a>&gt;</s=
pan> wrote:<br>


<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div dir=3D"ltr">=
Hi<br><br>I have implemented precision formatting support in grub_printf. F=
ollowing is the diff (of kern/misc.c)<br>


<br>Thanks<br>Deepak<br><br>###############start of diff<br>*** kern/misc.c=
=A0=A0=A0 2008-08-18 04:46:36.000000000 +0530<br>

--- /home/deepakv/orig/grub2-1.96+20080724/kern/misc.c=A0=A0=A0 2008-06-16 =
06:12:48.000000000 +0530<br>***************<br>*** 565,572 ****<br>=A0=A0=
=A0=A0=A0=A0=A0 *p++ =3D (d &gt; 9) ? d + &#39;a&#39; - 10 : d + &#39;0&#39=
;;<br>=A0=A0=A0=A0=A0 }<br>=A0=A0=A0 while (n /=3D base);<br>




-=A0=A0 if ( p =3D=3D str)<br>-=A0=A0=A0=A0 *p++ =3D &#39;0&#39;;<br>=A0=A0=
=A0 *p =3D 0;<br>=A0 <br>=A0=A0=A0 grub_reverse (str);<br>--- 565,570 ----<=
br>***************<br>*** 682,693 ****<br>=A0 =A0=A0=A0 write_char (*s++);<=
br>=A0=A0=A0=A0=A0 }<br>=A0 <br>-=A0=A0 void write_str_limit (const char *s=
, int count)<br>




-=A0=A0=A0=A0 {<br>-=A0=A0=A0=A0=A0=A0 while (*s &amp;&amp; count--)<br>- =
=A0=A0=A0 write_char (*s++);<br>-=A0=A0=A0=A0 }<br>- <br>=A0=A0=A0 void wri=
te_fill (const char ch, int n)<br>=A0=A0=A0=A0=A0 {<br>=A0=A0=A0=A0=A0=A0=
=A0 int i;<br>--- 680,685 ----<br>***************<br>*** 704,711 ****<br>




=A0 =A0=A0=A0 =A0 char tmp[32];<br>=A0 =A0=A0=A0 =A0 char *p;<br>=A0 =A0=A0=
=A0 =A0 unsigned int format1 =3D 0;<br>! =A0=A0=A0 =A0 unsigned int format2=
 =3D 1;<br>! =A0=A0=A0 =A0 grub_bool_t format2_default =3D TRUE;<br>=A0 =A0=
=A0=A0 =A0 char zerofill =3D &#39; &#39;;<br>=A0 =A0=A0=A0 =A0 int rightfil=
l =3D 0;<br>




=A0 =A0=A0=A0 =A0 int n;<br>--- 696,702 ----<br>=A0 =A0=A0=A0 =A0 char tmp[=
32];<br>=A0 =A0=A0=A0 =A0 char *p;<br>=A0 =A0=A0=A0 =A0 unsigned int format=
1 =3D 0;<br>! =A0=A0=A0 =A0 unsigned int format2 =3D 3;<br>=A0 =A0=A0=A0 =
=A0 char zerofill =3D &#39; &#39;;<br>=A0 =A0=A0=A0 =A0 int rightfill =3D 0=
;<br>




=A0 =A0=A0=A0 =A0 int n;<br>***************<br>*** 723,737 ****<br>=A0 =A0=
=A0=A0 =A0 while (*p &amp;&amp; grub_isdigit (*p))<br>=A0 =A0=A0=A0 =A0=A0=
=A0 p++;<br>=A0 <br>! =A0=A0=A0 =A0 if (p &gt; fmt || *p =3D=3D &#39;.&#39;=
)<br>=A0 =A0=A0=A0 =A0=A0=A0 {<br>=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 char s[p - =
fmt + 1];<br>




=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 grub_strncpy (s, fmt, p - fmt);<br>=A0 =A0=A0=
=A0 =A0=A0=A0=A0=A0 s[p - fmt] =3D 0;<br>=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 if (=
s[0] =3D=3D &#39;0&#39;)<br>=A0 =A0=A0=A0 =A0=A0=A0 zerofill =3D &#39;0&#39=
;;<br>! =A0=A0=A0 =A0=A0=A0=A0=A0 if (p - fmt)<br>! =A0=A0=A0 =A0=A0=A0=A0=
=A0=A0=A0 format1 =3D grub_strtoul (s, 0, 10);<br>




=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 fmt =3D p;<br>=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 i=
f (*p &amp;&amp; *p =3D=3D &#39;.&#39;)<br>=A0 =A0=A0=A0 =A0=A0=A0 {<br>---=
 714,727 ----<br>=A0 =A0=A0=A0 =A0 while (*p &amp;&amp; grub_isdigit (*p))<=
br>=A0 =A0=A0=A0 =A0=A0=A0 p++;<br>=A0 <br>! =A0=A0=A0 =A0 if (p &gt; fmt)<=
br>=A0 =A0=A0=A0 =A0=A0=A0 {<br>




=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 char s[p - fmt + 1];<br>=A0 =A0=A0=A0 =A0=A0=
=A0=A0=A0 grub_strncpy (s, fmt, p - fmt);<br>=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 =
s[p - fmt] =3D 0;<br>=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 if (s[0] =3D=3D &#39;0&#=
39;)<br>=A0 =A0=A0=A0 =A0=A0=A0 zerofill =3D &#39;0&#39;;<br>! =A0=A0=A0 =
=A0=A0=A0=A0=A0 format1 =3D grub_strtoul (s, 0, 10);<br>




=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 fmt =3D p;<br>=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 i=
f (*p &amp;&amp; *p =3D=3D &#39;.&#39;)<br>=A0 =A0=A0=A0 =A0=A0=A0 {<br>***=
************<br>*** 747,755 ****<br>=A0 =A0=A0=A0 =A0=A0=A0 =A0=A0=A0=A0=A0=
 format2 =3D grub_strtoul (fstr, 0, 10);<br>=A0 =A0=A0=A0 =A0=A0=A0 =A0=A0=
=A0=A0=A0 fmt =3D p;<br>=A0 =A0=A0=A0 =A0=A0=A0 =A0=A0=A0 }<br>




- =A0=A0=A0 =A0=A0=A0 =A0 else<br>- =A0=A0=A0 =A0=A0=A0 =A0=A0=A0 format2 =
=3D 0;<br>- =A0=A0=A0 =A0=A0=A0 =A0 format2_default =3D FALSE;<br>=A0 =A0=
=A0=A0 =A0=A0=A0 }<br>=A0 =A0=A0=A0 =A0=A0=A0 }<br>=A0 <br>--- 737,742 ----=
<br>***************<br>*** 790,806 ****<br>=A0 =A0=A0=A0 =A0=A0=A0 =A0=A0=
=A0 n =3D va_arg (args, int);<br>




=A0 =A0=A0=A0 =A0=A0=A0 =A0 grub_itoa (tmp, c, n);<br>=A0 =A0=A0=A0 =A0=A0=
=A0 }<br>! =A0=A0=A0 =A0=A0=A0=A0=A0 if ( format2 =3D=3D 0 &amp;&amp; grub_=
strcmp (tmp, &quot;0&quot;) =3D=3D 0)<br>! =A0=A0=A0 =A0=A0=A0 break;<br>! =
=A0=A0=A0 =A0=A0=A0=A0=A0 if ( grub_strlen (tmp) &gt; format2)<br>! =A0=A0=
=A0 =A0=A0=A0=A0=A0=A0=A0 format2 =3D grub_strlen (tmp);<br>




! =A0=A0=A0 =A0=A0=A0=A0=A0 if (! rightfill &amp;&amp; format2 &lt; format1=
)<br>! =A0=A0=A0 =A0=A0=A0 write_fill (zerofill, format1 - format2);<br>! =
=A0=A0=A0 =A0=A0=A0=A0=A0 if ( grub_strlen (tmp) &lt; format2)<br>! =A0=A0=
=A0 =A0=A0=A0 write_fill (&#39;0&#39;, format2 - grub_strlen (tmp));<br>




=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 write_str (tmp);<br>! =A0=A0=A0 =A0=A0=A0=A0=
=A0 if (rightfill &amp;&amp; format2 &lt; format1)<br>! =A0=A0=A0 =A0=A0=A0=
 write_fill (zerofill, format1 - format2);<br>=A0 =A0=A0=A0 =A0=A0=A0=A0=A0=
 break;<br>=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 <br>=A0 =A0=A0=A0 =A0=A0=A0 case &=
#39;c&#39;:<br>--- 777,787 ----<br>




=A0 =A0=A0=A0 =A0=A0=A0 =A0=A0=A0 n =3D va_arg (args, int);<br>=A0 =A0=A0=
=A0 =A0=A0=A0 =A0 grub_itoa (tmp, c, n);<br>=A0 =A0=A0=A0 =A0=A0=A0 }<br>! =
=A0=A0=A0 =A0=A0=A0=A0=A0 if (! rightfill &amp;&amp; grub_strlen (tmp) &lt;=
 format1)<br>! =A0=A0=A0 =A0=A0=A0 write_fill (zerofill, format1 - grub_str=
len (tmp));<br>




=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 write_str (tmp);<br>! =A0=A0=A0 =A0=A0=A0=A0=
=A0 if (rightfill &amp;&amp; grub_strlen (tmp) &lt; format1)<br>! =A0=A0=A0=
 =A0=A0=A0 write_fill (zerofill, format1 - grub_strlen (tmp));<br>=A0 =A0=
=A0=A0 =A0=A0=A0=A0=A0 break;<br>=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 <br>=A0 =A0=
=A0=A0 =A0=A0=A0 case &#39;c&#39;:<br>




***************<br>*** 862,895 ****<br>=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 p =3D =
va_arg (args, char *);<br>=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 if (p)<br>=A0 =A0=
=A0=A0 =A0=A0=A0 {<br>! =A0=A0=A0 =A0=A0=A0 =A0 if ( format2_default )<br>!=
 =A0=A0=A0 =A0=A0=A0 =A0=A0=A0 {<br>! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 i=
f (!rightfill &amp;&amp; grub_strlen (p) &lt; format1)<br>




! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0=A0=A0=A0=A0 write_fill (&#39; &#39;, format=
1 - grub_strlen (p));<br>=A0 =A0=A0=A0 =A0=A0=A0 =A0 <br>! =A0=A0=A0 =A0=A0=
=A0 =A0=A0=A0=A0=A0 write_str (p);<br>=A0 =A0=A0=A0 =A0=A0=A0 =A0 <br>! =A0=
=A0=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 if (rightfill &amp;&amp; grub_strlen (p) &=
lt; format1)<br>! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0=A0=A0=A0=A0 write_fill (&#3=
9; &#39;, format1 - grub_strlen (p));<br>




! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0 }<br>! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0 else<b=
r>! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0 {<br>! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0=A0=
=A0 if (!rightfill &amp;&amp; format2 &lt; format1)<br>! =A0=A0=A0 =A0=A0=
=A0 =A0=A0=A0=A0=A0=A0=A0 write_fill (&#39; &#39;, format1 - format2);<br>!=
 =A0=A0=A0 =A0=A0=A0 =A0 <br>! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 if ( gru=
b_strlen (p) &lt; format2)<br>




! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0=A0=A0=A0=A0 {<br>! =A0=A0=A0 =A0=A0=A0 =A0=
=A0=A0=A0=A0=A0=A0=A0=A0 if ( format2 &lt;=3D format1)<br>! =A0=A0=A0 =A0=
=A0=A0 =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 write_fill (&#39; &#39;, format2 -=
 grub_strlen (p));<br>! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0=A0=A0=A0=A0=A0=A0 els=
e<br>! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 write_fill (&#=
39; &#39;, format1 - grub_strlen (p));<br>




! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0=A0=A0=A0=A0 }<br>! <br>! =A0=A0=A0 =A0=A0=
=A0 =A0=A0=A0=A0=A0 write_str_limit (p, format2);<br>! =A0=A0=A0 =A0=A0=A0 =
=A0 <br>! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 if (rightfill &amp;&amp; form=
at2 &lt; format1)<br>! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0=A0=A0=A0=A0 write_fill=
 (&#39; &#39;, format1 - format2);<br>




! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0 }<br>=A0 =A0=A0=A0 =A0=A0=A0 }<br>=A0 =A0=
=A0=A0 =A0=A0=A0=A0=A0 else<br>=A0 =A0=A0=A0 =A0=A0=A0 write_str (&quot;(nu=
ll)&quot;);<br>--- 843,855 ----<br>=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 p =3D va_a=
rg (args, char *);<br>=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 if (p)<br>=A0 =A0=A0=A0=
 =A0=A0=A0 {<br>! =A0=A0=A0 =A0=A0=A0 =A0 if (!rightfill &amp;&amp; grub_st=
rlen (p) &lt; format1)<br>




! =A0=A0=A0 =A0=A0=A0 =A0=A0=A0 write_fill (zerofill, format1 - grub_strlen=
 (p));<br>=A0 =A0=A0=A0 =A0=A0=A0 =A0 <br>! =A0=A0=A0 =A0=A0=A0 =A0 write_s=
tr (p);<br>=A0 =A0=A0=A0 =A0=A0=A0 =A0 <br>! =A0=A0=A0 =A0=A0=A0 =A0 if (ri=
ghtfill &amp;&amp; grub_strlen (p) &lt; format1)<br>! =A0=A0=A0 =A0=A0=A0 =
=A0=A0=A0 write_fill (zerofill, format1 - grub_strlen (p));<br>




=A0 =A0=A0=A0 =A0=A0=A0 }<br>=A0 =A0=A0=A0 =A0=A0=A0=A0=A0 else<br>=A0 =A0=
=A0=A0 =A0=A0=A0 write_str (&quot;(null)&quot;);<br><br>###############end =
of diff<br><br>######start of test case<br>int main()<br>{<br>=A0=A0=A0 typ=
edef int (*printf_ptr)(char const *str, ...);<br>




=A0=A0=A0 printf_ptr p;<br>=A0=A0=A0 if(getenv(&quot;GRUB_PRINTF&quot;))<br=
>=A0=A0=A0 {<br>=A0=A0=A0 =A0=A0=A0 printf(&quot;using grub_printf\n&quot;)=
;<br>=A0=A0=A0 =A0=A0=A0 p =3D grub_printf;<br>=A0=A0=A0 }<br>=A0=A0=A0 els=
e<br>=A0=A0=A0 {<br>=A0=A0=A0 =A0=A0=A0 printf(&quot;using printf\n&quot;);=
<br>




=A0=A0=A0 =A0=A0=A0 p =3D printf;<br>=A0=A0=A0 }<br>=A0=A0=A0 p(&quot;##%4.=
2d##\n&quot;,1);<br>=A0=A0=A0 p(&quot;##%4.2d##\n&quot;,12);<br>=A0=A0=A0 p=
(&quot;##%4.2d##\n&quot;,123);<br>=A0=A0=A0 p(&quot;##%4.2d##\n&quot;,1234)=
;<br>=A0=A0=A0 p(&quot;##%4.2d##\n&quot;,12345);<br>




=A0=A0=A0 p(&quot;##%3.3d##\n&quot;,12);<br>=A0=A0=A0 p(&quot;##%3.3d##\n&q=
uot;,123);<br>=A0=A0=A0 p(&quot;##%3.3d##\n&quot;,1234);<br>=A0=A0=A0 p(&qu=
ot;##%2.4d##\n&quot;,12345);<br>=A0=A0=A0 p(&quot;##%2.4d##\n&quot;,1234);<=
br>=A0=A0=A0 p(&quot;##%2.4d##\n&quot;,123);<br>




=A0=A0=A0 p(&quot;##%2.4d##\n&quot;,12);<br>=A0=A0=A0 p(&quot;##%2.4d##\n&q=
uot;,1);<br>=A0=A0=A0 p(&quot;##%.0d##\n&quot;,0);<br>=A0=A0=A0 p(&quot;##%=
.0d##\n&quot;,1);<br>=A0=A0=A0 p(&quot;##%4.2s##\n&quot;,&quot;1&quot;);<br=
>=A0=A0=A0 p(&quot;##%4.2s##\n&quot;,&quot;12&quot;);<br>




=A0=A0=A0 p(&quot;##%4.2s##\n&quot;,&quot;123&quot;);<br>=A0=A0=A0 p(&quot;=
##%4.2s##\n&quot;,&quot;1234&quot;);<br>=A0=A0=A0 p(&quot;##%4.2s##\n&quot;=
,&quot;12345&quot;);<br>=A0=A0=A0 p(&quot;##%3.3s##\n&quot;,&quot;12&quot;)=
;<br>=A0=A0=A0 p(&quot;##%3.3s##\n&quot;,&quot;123&quot;);<br>




=A0=A0=A0 p(&quot;##%3.3s##\n&quot;,&quot;1234&quot;);<br>=A0=A0=A0 p(&quot=
;##%2.4s##\n&quot;,&quot;12345&quot;);<br>=A0=A0=A0 p(&quot;##%2.4s##\n&quo=
t;,&quot;1234&quot;);<br>=A0=A0=A0 p(&quot;##%2.4s##\n&quot;,&quot;123&quot=
;);<br>=A0=A0=A0 p(&quot;##%2.4s##\n&quot;,&quot;12&quot;);<br>




=A0=A0=A0 p(&quot;##%2.4s##\n&quot;,&quot;1&quot;);<br>=A0=A0=A0 return 0;<=
br>}<br></div>
</blockquote></div><br></div></div></div>
</blockquote></div><br></div></div></div>
</blockquote></div><br>

--0016e64f80b4d65b640464e81091--


