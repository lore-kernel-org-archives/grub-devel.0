Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUxCH-0000bS-CV
	for mharc-grub-devel@gnu.org; Mon, 18 Aug 2008 01:22:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUxCD-0000Zp-RE
	for grub-devel@gnu.org; Mon, 18 Aug 2008 01:22:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUxCC-0000Z9-RJ
	for grub-devel@gnu.org; Mon, 18 Aug 2008 01:22:25 -0400
Received: from [199.232.76.173] (port=55250 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUxCC-0000Yu-Iu
	for grub-devel@gnu.org; Mon, 18 Aug 2008 01:22:24 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:31037)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <deepak.vankadaru@gmail.com>) id 1KUxCA-0000mj-Uo
	for grub-devel@gnu.org; Mon, 18 Aug 2008 01:22:24 -0400
Received: by ti-out-0910.google.com with SMTP id u5so822203tia.10
	for <grub-devel@gnu.org>; Sun, 17 Aug 2008 22:22:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=EpYfoREPgQRrVX/K5fWmoQbNWuZ7kzpWnPmIoVbIoF8=;
	b=jyNajQVFv2zHWXYY2SPuBom2tHNn9yCT/SpvqNCrARgDgovnntCemfuYAi63RtX21L
	NqyzG1QZzYqpdSOp0HjGiNiVpLDkce7k36/sbCIn7xbwXiAwCwczFVqUM+Ki3LAJn3PK
	mwNnPzH6r2sAhApdrNWQN8qiLvNaFD3Pye+Kc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=l0oN7QY4ViZ726aHZ+DLtcUTF6kmPTxYAmaa7/S0fhqHCua7sDlZ/H3LLDo7t5TxDL
	LDThTUrqbs9VDOcNU9GRK2sjtVjGDG+n3d2cIijgB9ehdc8/3ApAPnPJHsqgh43vik2w
	/x1xVv8g/dLVnfX3osepfsjETzuFyF7bq1RTA=
Received: by 10.110.15.19 with SMTP id 19mr5258800tio.42.1219036940650;
	Sun, 17 Aug 2008 22:22:20 -0700 (PDT)
Received: by 10.110.26.19 with HTTP; Sun, 17 Aug 2008 22:22:20 -0700 (PDT)
Message-ID: <affa79920808172222j1dd7565bmdcdec43e988e723e@mail.gmail.com>
Date: Mon, 18 Aug 2008 10:52:20 +0530
From: "Deepak Vankadaru" <deepak.vankadaru@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <affa79920808171058s2eee060cub12928ea33b50d82@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_42265_21688934.1219036940640"
References: <affa79920808171058s2eee060cub12928ea33b50d82@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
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
X-List-Received-Date: Mon, 18 Aug 2008 05:22:26 -0000

------=_Part_42265_21688934.1219036940640
Content-Type: multipart/alternative; 
	boundary="----=_Part_42266_2402838.1219036940640"

------=_Part_42266_2402838.1219036940640
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Attached the same in unified diff format.

This is listed in known bugs (http://grub.enbug.org/KnownBugs)

On Sun, Aug 17, 2008 at 11:28 PM, Deepak Vankadaru <
deepak.vankadaru@gmail.com> wrote:

> Hi
>
> I have implemented precision formatting support in grub_printf. Following
> is the diff (of kern/misc.c)
>
> Thanks
> Deepak
>
> ###############start of diff
> *** kern/misc.c    2008-08-18 04:46:36.000000000 +0530
> --- /home/deepakv/orig/grub2-1.96+20080724/kern/misc.c    2008-06-16
> 06:12:48.000000000 +0530
> ***************
> *** 565,572 ****
>         *p++ = (d > 9) ? d + 'a' - 10 : d + '0';
>       }
>     while (n /= base);
> -   if ( p == str)
> -     *p++ = '0';
>     *p = 0;
>
>     grub_reverse (str);
> --- 565,570 ----
> ***************
> *** 682,693 ****
>       write_char (*s++);
>       }
>
> -   void write_str_limit (const char *s, int count)
> -     {
> -       while (*s && count--)
> -     write_char (*s++);
> -     }
> -
>     void write_fill (const char ch, int n)
>       {
>         int i;
> --- 680,685 ----
> ***************
> *** 704,711 ****
>         char tmp[32];
>         char *p;
>         unsigned int format1 = 0;
> !       unsigned int format2 = 1;
> !       grub_bool_t format2_default = TRUE;
>         char zerofill = ' ';
>         int rightfill = 0;
>         int n;
> --- 696,702 ----
>         char tmp[32];
>         char *p;
>         unsigned int format1 = 0;
> !       unsigned int format2 = 3;
>         char zerofill = ' ';
>         int rightfill = 0;
>         int n;
> ***************
> *** 723,737 ****
>         while (*p && grub_isdigit (*p))
>           p++;
>
> !       if (p > fmt || *p == '.')
>           {
>             char s[p - fmt + 1];
>             grub_strncpy (s, fmt, p - fmt);
>             s[p - fmt] = 0;
>             if (s[0] == '0')
>           zerofill = '0';
> !           if (p - fmt)
> !             format1 = grub_strtoul (s, 0, 10);
>             fmt = p;
>             if (*p && *p == '.')
>           {
> --- 714,727 ----
>         while (*p && grub_isdigit (*p))
>           p++;
>
> !       if (p > fmt)
>           {
>             char s[p - fmt + 1];
>             grub_strncpy (s, fmt, p - fmt);
>             s[p - fmt] = 0;
>             if (s[0] == '0')
>           zerofill = '0';
> !           format1 = grub_strtoul (s, 0, 10);
>             fmt = p;
>             if (*p && *p == '.')
>           {
> ***************
> *** 747,755 ****
>                 format2 = grub_strtoul (fstr, 0, 10);
>                 fmt = p;
>               }
> -           else
> -             format2 = 0;
> -           format2_default = FALSE;
>           }
>           }
>
> --- 737,742 ----
> ***************
> *** 790,806 ****
>               n = va_arg (args, int);
>             grub_itoa (tmp, c, n);
>           }
> !           if ( format2 == 0 && grub_strcmp (tmp, "0") == 0)
> !         break;
> !           if ( grub_strlen (tmp) > format2)
> !             format2 = grub_strlen (tmp);
> !           if (! rightfill && format2 < format1)
> !         write_fill (zerofill, format1 - format2);
> !           if ( grub_strlen (tmp) < format2)
> !         write_fill ('0', format2 - grub_strlen (tmp));
>             write_str (tmp);
> !           if (rightfill && format2 < format1)
> !         write_fill (zerofill, format1 - format2);
>             break;
>
>           case 'c':
> --- 777,787 ----
>               n = va_arg (args, int);
>             grub_itoa (tmp, c, n);
>           }
> !           if (! rightfill && grub_strlen (tmp) < format1)
> !         write_fill (zerofill, format1 - grub_strlen (tmp));
>             write_str (tmp);
> !           if (rightfill && grub_strlen (tmp) < format1)
> !         write_fill (zerofill, format1 - grub_strlen (tmp));
>             break;
>
>           case 'c':
> ***************
> *** 862,895 ****
>             p = va_arg (args, char *);
>             if (p)
>           {
> !           if ( format2_default )
> !             {
> !               if (!rightfill && grub_strlen (p) < format1)
> !                 write_fill (' ', format1 - grub_strlen (p));
>
> !               write_str (p);
>
> !               if (rightfill && grub_strlen (p) < format1)
> !                 write_fill (' ', format1 - grub_strlen (p));
> !             }
> !             else
> !             {
> !               if (!rightfill && format2 < format1)
> !                 write_fill (' ', format1 - format2);
> !
> !               if ( grub_strlen (p) < format2)
> !                 {
> !                   if ( format2 <= format1)
> !                     write_fill (' ', format2 - grub_strlen (p));
> !                   else
> !                     write_fill (' ', format1 - grub_strlen (p));
> !                 }
> !
> !               write_str_limit (p, format2);
> !
> !               if (rightfill && format2 < format1)
> !                 write_fill (' ', format1 - format2);
> !             }
>           }
>             else
>           write_str ("(null)");
> --- 843,855 ----
>             p = va_arg (args, char *);
>             if (p)
>           {
> !           if (!rightfill && grub_strlen (p) < format1)
> !             write_fill (zerofill, format1 - grub_strlen (p));
>
> !           write_str (p);
>
> !           if (rightfill && grub_strlen (p) < format1)
> !             write_fill (zerofill, format1 - grub_strlen (p));
>           }
>             else
>           write_str ("(null)");
>
> ###############end of diff
>
> ######start of test case
> int main()
> {
>     typedef int (*printf_ptr)(char const *str, ...);
>     printf_ptr p;
>     if(getenv("GRUB_PRINTF"))
>     {
>         printf("using grub_printf\n");
>         p = grub_printf;
>     }
>     else
>     {
>         printf("using printf\n");
>         p = printf;
>     }
>     p("##%4.2d##\n",1);
>     p("##%4.2d##\n",12);
>     p("##%4.2d##\n",123);
>     p("##%4.2d##\n",1234);
>     p("##%4.2d##\n",12345);
>     p("##%3.3d##\n",12);
>     p("##%3.3d##\n",123);
>     p("##%3.3d##\n",1234);
>     p("##%2.4d##\n",12345);
>     p("##%2.4d##\n",1234);
>     p("##%2.4d##\n",123);
>     p("##%2.4d##\n",12);
>     p("##%2.4d##\n",1);
>     p("##%.0d##\n",0);
>     p("##%.0d##\n",1);
>     p("##%4.2s##\n","1");
>     p("##%4.2s##\n","12");
>     p("##%4.2s##\n","123");
>     p("##%4.2s##\n","1234");
>     p("##%4.2s##\n","12345");
>     p("##%3.3s##\n","12");
>     p("##%3.3s##\n","123");
>     p("##%3.3s##\n","1234");
>     p("##%2.4s##\n","12345");
>     p("##%2.4s##\n","1234");
>     p("##%2.4s##\n","123");
>     p("##%2.4s##\n","12");
>     p("##%2.4s##\n","1");
>     return 0;
> }
>

------=_Part_42266_2402838.1219036940640
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div dir="ltr">Attached the same in unified diff format.<br><br>This is listed in known bugs (<a href="http://grub.enbug.org/KnownBugs">http://grub.enbug.org/KnownBugs</a>)<br><br><div class="gmail_quote">On Sun, Aug 17, 2008 at 11:28 PM, Deepak Vankadaru <span dir="ltr">&lt;<a href="mailto:deepak.vankadaru@gmail.com">deepak.vankadaru@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div dir="ltr">Hi<br><br>I have implemented precision formatting support in grub_printf. Following is the diff (of kern/misc.c)<br>
<br>Thanks<br>Deepak<br><br>###############start of diff<br>*** kern/misc.c&nbsp;&nbsp;&nbsp; 2008-08-18 04:46:36.000000000 +0530<br>

--- /home/deepakv/orig/grub2-1.96+20080724/kern/misc.c&nbsp;&nbsp;&nbsp; 2008-06-16 06:12:48.000000000 +0530<br>***************<br>*** 565,572 ****<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *p++ = (d &gt; 9) ? d + &#39;a&#39; - 10 : d + &#39;0&#39;;<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>&nbsp;&nbsp;&nbsp; while (n /= base);<br>


-&nbsp;&nbsp; if ( p == str)<br>-&nbsp;&nbsp;&nbsp;&nbsp; *p++ = &#39;0&#39;;<br>&nbsp;&nbsp;&nbsp; *p = 0;<br>&nbsp; <br>&nbsp;&nbsp;&nbsp; grub_reverse (str);<br>--- 565,570 ----<br>***************<br>*** 682,693 ****<br>&nbsp; &nbsp;&nbsp;&nbsp; write_char (*s++);<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>&nbsp; <br>-&nbsp;&nbsp; void write_str_limit (const char *s, int count)<br>


-&nbsp;&nbsp;&nbsp;&nbsp; {<br>-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; while (*s &amp;&amp; count--)<br>- &nbsp;&nbsp;&nbsp; write_char (*s++);<br>-&nbsp;&nbsp;&nbsp;&nbsp; }<br>- <br>&nbsp;&nbsp;&nbsp; void write_fill (const char ch, int n)<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; {<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; int i;<br>--- 680,685 ----<br>***************<br>*** 704,711 ****<br>


&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; char tmp[32];<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; char *p;<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; unsigned int format1 = 0;<br>! &nbsp;&nbsp;&nbsp; &nbsp; unsigned int format2 = 1;<br>! &nbsp;&nbsp;&nbsp; &nbsp; grub_bool_t format2_default = TRUE;<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; char zerofill = &#39; &#39;;<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; int rightfill = 0;<br>


&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; int n;<br>--- 696,702 ----<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; char tmp[32];<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; char *p;<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; unsigned int format1 = 0;<br>! &nbsp;&nbsp;&nbsp; &nbsp; unsigned int format2 = 3;<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; char zerofill = &#39; &#39;;<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; int rightfill = 0;<br>


&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; int n;<br>***************<br>*** 723,737 ****<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; while (*p &amp;&amp; grub_isdigit (*p))<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; p++;<br>&nbsp; <br>! &nbsp;&nbsp;&nbsp; &nbsp; if (p &gt; fmt || *p == &#39;.&#39;)<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; {<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; char s[p - fmt + 1];<br>


&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_strncpy (s, fmt, p - fmt);<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s[p - fmt] = 0;<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (s[0] == &#39;0&#39;)<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; zerofill = &#39;0&#39;;<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (p - fmt)<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; format1 = grub_strtoul (s, 0, 10);<br>


&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fmt = p;<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (*p &amp;&amp; *p == &#39;.&#39;)<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; {<br>--- 714,727 ----<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; while (*p &amp;&amp; grub_isdigit (*p))<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; p++;<br>&nbsp; <br>! &nbsp;&nbsp;&nbsp; &nbsp; if (p &gt; fmt)<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; {<br>


&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; char s[p - fmt + 1];<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_strncpy (s, fmt, p - fmt);<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s[p - fmt] = 0;<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (s[0] == &#39;0&#39;)<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; zerofill = &#39;0&#39;;<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; format1 = grub_strtoul (s, 0, 10);<br>


&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fmt = p;<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (*p &amp;&amp; *p == &#39;.&#39;)<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; {<br>***************<br>*** 747,755 ****<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; format2 = grub_strtoul (fstr, 0, 10);<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fmt = p;<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; }<br>


- &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; else<br>- &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; format2 = 0;<br>- &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; format2_default = FALSE;<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; }<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; }<br>&nbsp; <br>--- 737,742 ----<br>***************<br>*** 790,806 ****<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; n = va_arg (args, int);<br>


&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; grub_itoa (tmp, c, n);<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; }<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if ( format2 == 0 &amp;&amp; grub_strcmp (tmp, &quot;0&quot;) == 0)<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; break;<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if ( grub_strlen (tmp) &gt; format2)<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; format2 = grub_strlen (tmp);<br>


! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (! rightfill &amp;&amp; format2 &lt; format1)<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; write_fill (zerofill, format1 - format2);<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if ( grub_strlen (tmp) &lt; format2)<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; write_fill (&#39;0&#39;, format2 - grub_strlen (tmp));<br>


&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; write_str (tmp);<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (rightfill &amp;&amp; format2 &lt; format1)<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; write_fill (zerofill, format1 - format2);<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; break;<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; case &#39;c&#39;:<br>--- 777,787 ----<br>


&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; n = va_arg (args, int);<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; grub_itoa (tmp, c, n);<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; }<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (! rightfill &amp;&amp; grub_strlen (tmp) &lt; format1)<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; write_fill (zerofill, format1 - grub_strlen (tmp));<br>


&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; write_str (tmp);<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (rightfill &amp;&amp; grub_strlen (tmp) &lt; format1)<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; write_fill (zerofill, format1 - grub_strlen (tmp));<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; break;<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; case &#39;c&#39;:<br>


***************<br>*** 862,895 ****<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; p = va_arg (args, char *);<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (p)<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; {<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; if ( format2_default )<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; {<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (!rightfill &amp;&amp; grub_strlen (p) &lt; format1)<br>


! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; write_fill (&#39; &#39;, format1 - grub_strlen (p));<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; <br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; write_str (p);<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; <br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (rightfill &amp;&amp; grub_strlen (p) &lt; format1)<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; write_fill (&#39; &#39;, format1 - grub_strlen (p));<br>


! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; }<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; else<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; {<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (!rightfill &amp;&amp; format2 &lt; format1)<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; write_fill (&#39; &#39;, format1 - format2);<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; <br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if ( grub_strlen (p) &lt; format2)<br>


! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; {<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if ( format2 &lt;= format1)<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; write_fill (&#39; &#39;, format2 - grub_strlen (p));<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; else<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; write_fill (&#39; &#39;, format1 - grub_strlen (p));<br>


! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>! <br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; write_str_limit (p, format2);<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; <br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (rightfill &amp;&amp; format2 &lt; format1)<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; write_fill (&#39; &#39;, format1 - format2);<br>


! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; }<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; }<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; else<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; write_str (&quot;(null)&quot;);<br>--- 843,855 ----<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; p = va_arg (args, char *);<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (p)<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; {<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; if (!rightfill &amp;&amp; grub_strlen (p) &lt; format1)<br>


! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; write_fill (zerofill, format1 - grub_strlen (p));<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; <br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; write_str (p);<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; <br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; if (rightfill &amp;&amp; grub_strlen (p) &lt; format1)<br>! &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; write_fill (zerofill, format1 - grub_strlen (p));<br>


&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; }<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; else<br>&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; write_str (&quot;(null)&quot;);<br><br>###############end of diff<br><br>######start of test case<br>int main()<br>{<br>&nbsp;&nbsp;&nbsp; typedef int (*printf_ptr)(char const *str, ...);<br>


&nbsp;&nbsp;&nbsp; printf_ptr p;<br>&nbsp;&nbsp;&nbsp; if(getenv(&quot;GRUB_PRINTF&quot;))<br>&nbsp;&nbsp;&nbsp; {<br>&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; printf(&quot;using grub_printf\n&quot;);<br>&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; p = grub_printf;<br>&nbsp;&nbsp;&nbsp; }<br>&nbsp;&nbsp;&nbsp; else<br>&nbsp;&nbsp;&nbsp; {<br>&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; printf(&quot;using printf\n&quot;);<br>


&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; p = printf;<br>&nbsp;&nbsp;&nbsp; }<br>&nbsp;&nbsp;&nbsp; p(&quot;##%4.2d##\n&quot;,1);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%4.2d##\n&quot;,12);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%4.2d##\n&quot;,123);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%4.2d##\n&quot;,1234);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%4.2d##\n&quot;,12345);<br>


&nbsp;&nbsp;&nbsp; p(&quot;##%3.3d##\n&quot;,12);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%3.3d##\n&quot;,123);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%3.3d##\n&quot;,1234);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%2.4d##\n&quot;,12345);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%2.4d##\n&quot;,1234);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%2.4d##\n&quot;,123);<br>


&nbsp;&nbsp;&nbsp; p(&quot;##%2.4d##\n&quot;,12);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%2.4d##\n&quot;,1);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%.0d##\n&quot;,0);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%.0d##\n&quot;,1);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%4.2s##\n&quot;,&quot;1&quot;);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%4.2s##\n&quot;,&quot;12&quot;);<br>


&nbsp;&nbsp;&nbsp; p(&quot;##%4.2s##\n&quot;,&quot;123&quot;);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%4.2s##\n&quot;,&quot;1234&quot;);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%4.2s##\n&quot;,&quot;12345&quot;);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%3.3s##\n&quot;,&quot;12&quot;);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%3.3s##\n&quot;,&quot;123&quot;);<br>


&nbsp;&nbsp;&nbsp; p(&quot;##%3.3s##\n&quot;,&quot;1234&quot;);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%2.4s##\n&quot;,&quot;12345&quot;);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%2.4s##\n&quot;,&quot;1234&quot;);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%2.4s##\n&quot;,&quot;123&quot;);<br>&nbsp;&nbsp;&nbsp; p(&quot;##%2.4s##\n&quot;,&quot;12&quot;);<br>


&nbsp;&nbsp;&nbsp; p(&quot;##%2.4s##\n&quot;,&quot;1&quot;);<br>&nbsp;&nbsp;&nbsp; return 0;<br>}<br></div>
</blockquote></div><br></div>

------=_Part_42266_2402838.1219036940640--

------=_Part_42265_21688934.1219036940640
Content-Type: application/octet-stream; name=misc.c.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fk0n3jr40
Content-Disposition: attachment; filename=misc.c.diff

LS0tIC9ob21lL2RlZXBha3Yvb3JpZy9ncnViMi0xLjk2KzIwMDgwNzI0L2tlcm4vbWlzYy5jCTIw
MDgtMDYtMTYgMDY6MTI6NDguMDAwMDAwMDAwICswNTMwCisrKyBrZXJuL21pc2MuYwkyMDA4LTA4
LTE4IDA0OjQ2OjM2LjAwMDAwMDAwMCArMDUzMApAQCAtNTY1LDYgKzU2NSw4IEBACiAgICAgICAq
cCsrID0gKGQgPiA5KSA/IGQgKyAnYScgLSAxMCA6IGQgKyAnMCc7CiAgICAgfQogICB3aGlsZSAo
biAvPSBiYXNlKTsKKyAgaWYgKCBwID09IHN0cikKKyAgICAqcCsrID0gJzAnOwogICAqcCA9IDA7
CiAKICAgZ3J1Yl9yZXZlcnNlIChzdHIpOwpAQCAtNjgwLDYgKzY4MiwxMiBAQAogCXdyaXRlX2No
YXIgKCpzKyspOwogICAgIH0KIAorICB2b2lkIHdyaXRlX3N0cl9saW1pdCAoY29uc3QgY2hhciAq
cywgaW50IGNvdW50KQorICAgIHsKKyAgICAgIHdoaWxlICgqcyAmJiBjb3VudC0tKQorCXdyaXRl
X2NoYXIgKCpzKyspOworICAgIH0KKwogICB2b2lkIHdyaXRlX2ZpbGwgKGNvbnN0IGNoYXIgY2gs
IGludCBuKQogICAgIHsKICAgICAgIGludCBpOwpAQCAtNjk2LDcgKzcwNCw4IEBACiAJICBjaGFy
IHRtcFszMl07CiAJICBjaGFyICpwOwogCSAgdW5zaWduZWQgaW50IGZvcm1hdDEgPSAwOwotCSAg
dW5zaWduZWQgaW50IGZvcm1hdDIgPSAzOworCSAgdW5zaWduZWQgaW50IGZvcm1hdDIgPSAxOwor
CSAgZ3J1Yl9ib29sX3QgZm9ybWF0Ml9kZWZhdWx0ID0gVFJVRTsKIAkgIGNoYXIgemVyb2ZpbGwg
PSAnICc7CiAJICBpbnQgcmlnaHRmaWxsID0gMDsKIAkgIGludCBuOwpAQCAtNzE0LDE0ICs3MjMs
MTUgQEAKIAkgIHdoaWxlICgqcCAmJiBncnViX2lzZGlnaXQgKCpwKSkKIAkgICAgcCsrOwogCi0J
ICBpZiAocCA+IGZtdCkKKwkgIGlmIChwID4gZm10IHx8ICpwID09ICcuJykKIAkgICAgewogCSAg
ICAgIGNoYXIgc1twIC0gZm10ICsgMV07CiAJICAgICAgZ3J1Yl9zdHJuY3B5IChzLCBmbXQsIHAg
LSBmbXQpOwogCSAgICAgIHNbcCAtIGZtdF0gPSAwOwogCSAgICAgIGlmIChzWzBdID09ICcwJykK
IAkJemVyb2ZpbGwgPSAnMCc7Ci0JICAgICAgZm9ybWF0MSA9IGdydWJfc3RydG91bCAocywgMCwg
MTApOworCSAgICAgIGlmIChwIC0gZm10KQorCSAgICAgICAgZm9ybWF0MSA9IGdydWJfc3RydG91
bCAocywgMCwgMTApOwogCSAgICAgIGZtdCA9IHA7CiAJICAgICAgaWYgKCpwICYmICpwID09ICcu
JykKIAkJewpAQCAtNzM3LDYgKzc0Nyw5IEBACiAJCSAgICAgIGZvcm1hdDIgPSBncnViX3N0cnRv
dWwgKGZzdHIsIDAsIDEwKTsKIAkJICAgICAgZm10ID0gcDsKIAkJICAgIH0KKwkJICBlbHNlCisJ
CSAgICBmb3JtYXQyID0gMDsKKwkJICBmb3JtYXQyX2RlZmF1bHQgPSBGQUxTRTsKIAkJfQogCSAg
ICB9CiAKQEAgLTc3NywxMSArNzkwLDE3IEBACiAJCSAgICBuID0gdmFfYXJnIChhcmdzLCBpbnQp
OwogCQkgIGdydWJfaXRvYSAodG1wLCBjLCBuKTsKIAkJfQotCSAgICAgIGlmICghIHJpZ2h0Zmls
bCAmJiBncnViX3N0cmxlbiAodG1wKSA8IGZvcm1hdDEpCi0JCXdyaXRlX2ZpbGwgKHplcm9maWxs
LCBmb3JtYXQxIC0gZ3J1Yl9zdHJsZW4gKHRtcCkpOworCSAgICAgIGlmICggZm9ybWF0MiA9PSAw
ICYmIGdydWJfc3RyY21wICh0bXAsICIwIikgPT0gMCkKKwkJYnJlYWs7CisJICAgICAgaWYgKCBn
cnViX3N0cmxlbiAodG1wKSA+IGZvcm1hdDIpCisJICAgICAgICBmb3JtYXQyID0gZ3J1Yl9zdHJs
ZW4gKHRtcCk7CisJICAgICAgaWYgKCEgcmlnaHRmaWxsICYmIGZvcm1hdDIgPCBmb3JtYXQxKQor
CQl3cml0ZV9maWxsICh6ZXJvZmlsbCwgZm9ybWF0MSAtIGZvcm1hdDIpOworCSAgICAgIGlmICgg
Z3J1Yl9zdHJsZW4gKHRtcCkgPCBmb3JtYXQyKQorCQl3cml0ZV9maWxsICgnMCcsIGZvcm1hdDIg
LSBncnViX3N0cmxlbiAodG1wKSk7CiAJICAgICAgd3JpdGVfc3RyICh0bXApOwotCSAgICAgIGlm
IChyaWdodGZpbGwgJiYgZ3J1Yl9zdHJsZW4gKHRtcCkgPCBmb3JtYXQxKQotCQl3cml0ZV9maWxs
ICh6ZXJvZmlsbCwgZm9ybWF0MSAtIGdydWJfc3RybGVuICh0bXApKTsKKwkgICAgICBpZiAocmln
aHRmaWxsICYmIGZvcm1hdDIgPCBmb3JtYXQxKQorCQl3cml0ZV9maWxsICh6ZXJvZmlsbCwgZm9y
bWF0MSAtIGZvcm1hdDIpOwogCSAgICAgIGJyZWFrOwogCSAgICAgIAogCSAgICBjYXNlICdjJzoK
QEAgLTg0MywxMyArODYyLDM0IEBACiAJICAgICAgcCA9IHZhX2FyZyAoYXJncywgY2hhciAqKTsK
IAkgICAgICBpZiAocCkKIAkJewotCQkgIGlmICghcmlnaHRmaWxsICYmIGdydWJfc3RybGVuIChw
KSA8IGZvcm1hdDEpCi0JCSAgICB3cml0ZV9maWxsICh6ZXJvZmlsbCwgZm9ybWF0MSAtIGdydWJf
c3RybGVuIChwKSk7CisJCSAgaWYgKCBmb3JtYXQyX2RlZmF1bHQgKQorCQkgICAgeworCQkgICAg
ICBpZiAoIXJpZ2h0ZmlsbCAmJiBncnViX3N0cmxlbiAocCkgPCBmb3JtYXQxKQorCQkgICAgICAg
IHdyaXRlX2ZpbGwgKCcgJywgZm9ybWF0MSAtIGdydWJfc3RybGVuIChwKSk7CiAJCSAgCi0JCSAg
d3JpdGVfc3RyIChwKTsKKwkJICAgICAgd3JpdGVfc3RyIChwKTsKIAkJICAKLQkJICBpZiAocmln
aHRmaWxsICYmIGdydWJfc3RybGVuIChwKSA8IGZvcm1hdDEpCi0JCSAgICB3cml0ZV9maWxsICh6
ZXJvZmlsbCwgZm9ybWF0MSAtIGdydWJfc3RybGVuIChwKSk7CisJCSAgICAgIGlmIChyaWdodGZp
bGwgJiYgZ3J1Yl9zdHJsZW4gKHApIDwgZm9ybWF0MSkKKwkJICAgICAgICB3cml0ZV9maWxsICgn
ICcsIGZvcm1hdDEgLSBncnViX3N0cmxlbiAocCkpOworCQkgICAgfQorCQkgICAgZWxzZQorCQkg
ICAgeworCQkgICAgICBpZiAoIXJpZ2h0ZmlsbCAmJiBmb3JtYXQyIDwgZm9ybWF0MSkKKwkJICAg
ICAgICB3cml0ZV9maWxsICgnICcsIGZvcm1hdDEgLSBmb3JtYXQyKTsKKwkJICAKKwkJICAgICAg
aWYgKCBncnViX3N0cmxlbiAocCkgPCBmb3JtYXQyKQorCQkgICAgICAgIHsKKwkJICAgICAgICAg
IGlmICggZm9ybWF0MiA8PSBmb3JtYXQxKQorCQkgICAgICAgICAgICB3cml0ZV9maWxsICgnICcs
IGZvcm1hdDIgLSBncnViX3N0cmxlbiAocCkpOworCQkgICAgICAgICAgZWxzZQorCQkgICAgICAg
ICAgICB3cml0ZV9maWxsICgnICcsIGZvcm1hdDEgLSBncnViX3N0cmxlbiAocCkpOworCQkgICAg
ICAgIH0KKworCQkgICAgICB3cml0ZV9zdHJfbGltaXQgKHAsIGZvcm1hdDIpOworCQkgIAorCQkg
ICAgICBpZiAocmlnaHRmaWxsICYmIGZvcm1hdDIgPCBmb3JtYXQxKQorCQkgICAgICAgIHdyaXRl
X2ZpbGwgKCcgJywgZm9ybWF0MSAtIGZvcm1hdDIpOworCQkgICAgfQogCQl9CiAJICAgICAgZWxz
ZQogCQl3cml0ZV9zdHIgKCIobnVsbCkiKTsK
------=_Part_42265_21688934.1219036940640--


