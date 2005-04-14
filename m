Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DLv7a-00058h-7A
	for mharc-grub-devel@gnu.org; Wed, 13 Apr 2005 23:34:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DLv7T-00055D-Hq
	for grub-devel@gnu.org; Wed, 13 Apr 2005 23:34:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DLv7O-000521-5I
	for grub-devel@gnu.org; Wed, 13 Apr 2005 23:34:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DLv7M-0004wT-DZ
	for grub-devel@gnu.org; Wed, 13 Apr 2005 23:34:12 -0400
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DLv5R-0007ur-VD
	for grub-devel@gnu.org; Wed, 13 Apr 2005 23:32:14 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DLv4v-0007nJ-V2
	for grub-devel@gnu.org; Wed, 13 Apr 2005 23:31:42 -0400
Mime-Version: 1.0 (Apple Message framework v619.2)
In-Reply-To: <200502251812.04315.okuji@enbug.org>
References: <421A4CEA.5030603@yahoo.fr> <421F118C.5000504@yahoo.fr>
	<5118c6fb99a015e564cf60860935ce8d@penguinppc.org>
	<200502251812.04315.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <a6f3036e78c2b3459321f524ec84b59a@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 13 Apr 2005 22:31:40 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619.2)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7917edfa7b54bccdc048cdc70c2aeeb7bf350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [PATCHv2] dprintf implementation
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
X-List-Received-Date: Thu, 14 Apr 2005 03:34:21 -0000

On Feb 25, 2005, at 11:12 AM, Yoshinori K. Okuji wrote:
>
> grub_strword ("filesystem", "file") returns 0 in your implementation.
>
> If I write this function, I use grub_strstr and check if the previous
> character and the next character are boundaries.

This is a very good idea. The standalone testcase below works for me:

int
grub_isspace (int c)
{
     return (c == '\n' || c == '\r' || c == ' ' || c == '\t');
}

int
grub_iswordseparator (int c)
{
     return (grub_isspace (c) || c == ',' || c == ';' || c == '|' || c 
== '&');
}

int
grub_strword(const char *haystack, const char *needle)
{
     char *match;
     char *end;

     match = strstr (haystack, needle);

     if (match == NULL)
         return 0;
     if ((match > haystack) && (!grub_iswordseparator (match[-1])))
         return 0;

     end = match + strlen(needle)+1;
     if (*end && !grub_iswordseparator (*end))
         return 0;

     return 1;
}

int main(void)
{
     int i;
     char *list[][2] = {
         { "foo", "bar" },
         { "file", "file" },
         { "filesystem", "file" },
         { NULL, NULL},
     };

     for (i=0; list[i][0] != NULL; i++) {
         if (grub_strword (list[i][0], list[i][1]))
             printf ("%s/%s matched\n", list[i][0], list[i][1]);
         else
             printf ("%s/%s didn't match\n", list[i][0], list[i][1]);
     }
     return 0;
}

I would like to make sure Vincent's patch gets in soon, so that as I 
debug I can leave conditional debug printfs in the code where they're 
needed. I believe grub_strword was the only subject of conversation in 
his patch; are there any other comments? If so please speak up soon... 
:)

-Hollis



